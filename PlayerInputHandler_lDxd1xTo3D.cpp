// PlayerInputHandler_lDxd1xTo3D.cpp
// Implementation of player input handling in Unreal Engine

#include "GameFramework/PlayerController.h"
#include "GameFramework/Pawn.h"
#include "GameFramework/Character.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Components/InputComponent.h"

// Declare our input handling class
class PlayerInputHandler : public ACharacter
{
public:
    // Sets default values for this character's properties
    PlayerInputHandler();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

public:
    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

private:
    // Input functions
    void MoveForward(float Value);
    void MoveRight(float Value);
    void Turn(float Rate);
    void LookUp(float Rate);
    void Jump();
    void StopJumping();
    
    // Base turn rates
    float BaseTurnRate;
    float BaseLookUpRate;
};

// Constructor
PlayerInputHandler::PlayerInputHandler()
{
    // Set this character to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;
    
    // Set default turn rates
    BaseTurnRate = 45.0f;
    BaseLookUpRate = 45.0f;
}

// Called when the game starts or when spawned
void PlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
}

// Called every frame
void PlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void PlayerInputHandler::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupPlayerInputComponent(PlayerInputComponent);

    // Movement bindings
    PlayerInputComponent->BindAxis("MoveForward", this, &PlayerInputHandler::MoveForward);
    PlayerInputComponent->BindAxis("MoveRight", this, &PlayerInputHandler::MoveRight);
    
    // Mouse/Controller input bindings
    PlayerInputComponent->BindAxis("Turn", this, &PlayerInputHandler::Turn);
    PlayerInputComponent->BindAxis("LookUp", this, &PlayerInputHandler::LookUp);
    
    // Action bindings
    PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &PlayerInputHandler::Jump);
    PlayerInputComponent->BindAction("Jump", IE_Released, this, &PlayerInputHandler::StopJumping);
}

// Move forward/backward
void PlayerInputHandler::MoveForward(float Value)
{
    if ((Controller != nullptr) && (Value != 0.0f))
    {
        // Find out which way is forward
        const FRotator Rotation = Controller->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get forward vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
        AddMovementInput(Direction, Value);
    }
}

// Move right/left
void PlayerInputHandler::MoveRight(float Value)
{
    if ((Controller != nullptr) && (Value != 0.0f))
    {
        // Find out which way is right
        const FRotator Rotation = Controller->GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get right vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
        AddMovementInput(Direction, Value);
    }
}

// Turn (mouse horizontal movement)
void PlayerInputHandler::Turn(float Rate)
{
    AddControllerYawInput(Rate * BaseTurnRate * GetWorld()->GetDeltaSeconds());
}

// Look up/down (mouse vertical movement)
void PlayerInputHandler::LookUp(float Rate)
{
    AddControllerPitchInput(Rate * BaseLookUpRate * GetWorld()->GetDeltaSeconds());
}

// Jump action
void PlayerInputHandler::Jump()
{
    ACharacter::Jump();
}

// Stop jumping action
void PlayerInputHandler::StopJumping()
{
    ACharacter::StopJumping();
}