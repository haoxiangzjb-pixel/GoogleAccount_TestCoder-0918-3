// PlayerInputHandler.cpp
// A C++ class for handling player input in Unreal Engine

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerInput.h"
#include "InputCoreTypes.h"
#include "Engine/World.h"

// Player input handler class
class PlayerInputHandler : public APlayerController
{
    GENERATED_BODY()

public:
    // Constructor
    PlayerInputHandler();

    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupInputComponent() override;

protected:
    // Input functions
    void MoveForward(float Value);
    void MoveRight(float Value);
    void Turn(float Rate);
    void LookUp(float Rate);
    void Jump();
    void StopJumping();

private:
    // Reference to the controlled character
    ACharacter* ControlledCharacter;

    // Movement parameters
    float MoveForwardValue;
    float MoveRightValue;
};

// Constructor implementation
PlayerInputHandler::PlayerInputHandler()
{
    // Set this controller to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;
    
    // Initialize movement values
    MoveForwardValue = 0.0f;
    MoveRightValue = 0.0f;
}

// Called when the game starts or when spawned
void PlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    // Get reference to the controlled character
    ControlledCharacter = GetCharacter();
}

// Called every frame
void PlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
    
    // Apply movement if we have a controlled character
    if (ControlledCharacter)
    {
        // Add movement logic here if needed
    }
}

// Called to bind functionality to input
void PlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Bind input actions
    InputComponent->BindAxis("MoveForward", this, &PlayerInputHandler::MoveForward);
    InputComponent->BindAxis("MoveRight", this, &PlayerInputHandler::MoveRight);
    InputComponent->BindAxis("Turn", this, &PlayerInputHandler::Turn);
    InputComponent->BindAxis("LookUp", this, &PlayerInputHandler::LookUp);
    
    InputComponent->BindAction("Jump", IE_Pressed, this, &PlayerInputHandler::Jump);
    InputComponent->BindAction("Jump", IE_Released, this, &PlayerInputHandler::StopJumping);
}

// Move forward/backward
void PlayerInputHandler::MoveForward(float Value)
{
    if (ControlledCharacter && Value != 0.0f)
    {
        // Find forward direction
        const FRotator Rotation = ControlledCharacter->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);
        
        // Get forward vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
        
        // Add movement in that direction
        ControlledCharacter->AddMovementInput(Direction, Value);
    }
    
    MoveForwardValue = Value;
}

// Move right/left
void PlayerInputHandler::MoveRight(float Value)
{
    if (ControlledCharacter && Value != 0.0f)
    {
        // Find right direction
        const FRotator Rotation = ControlledCharacter->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);
        
        // Get right vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
        
        // Add movement in that direction
        ControlledCharacter->AddMovementInput(Direction, Value);
    }
    
    MoveRightValue = Value;
}

// Turn (mouse X-axis)
void PlayerInputHandler::Turn(float Rate)
{
    if (ControlledCharacter && Rate != 0.0f)
    {
        AddYawInput(Rate);
    }
}

// Look up/down (mouse Y-axis)
void PlayerInputHandler::LookUp(float Rate)
{
    if (ControlledCharacter && Rate != 0.0f)
    {
        AddPitchInput(Rate);
    }
}

// Jump action
void PlayerInputHandler::Jump()
{
    if (ControlledCharacter)
    {
        ControlledCharacter->Jump();
    }
}

// Stop jumping action
void PlayerInputHandler::StopJumping()
{
    if (ControlledCharacter)
    {
        ControlledCharacter->StopJumping();
    }
}