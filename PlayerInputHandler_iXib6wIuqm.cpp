// PlayerInputHandler_iXib6wIuqm.cpp
// A custom class for handling player input in Unreal Engine

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "Components/InputComponent.h"

// Custom Player Controller class for input handling
class APlayerInputController : public APlayerController
{
    GENERATED_BODY()

public:
    APlayerInputController();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

    // Called to bind functionality to input
    virtual void SetupInputComponent() override;

private:
    // Input functions
    void MoveForward(float Value);
    void MoveRight(float Value);
    void Turn(float Value);
    void LookUp(float Value);
    void Jump();
    void StopJumping();
};

APlayerInputController::APlayerInputController()
{
    // Set this character to call Tick() every frame. You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputController::BeginPlay()
{
    Super::BeginPlay();
}

void APlayerInputController::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Bind input actions
    InputComponent->BindAxis("MoveForward", this, &APlayerInputController::MoveForward);
    InputComponent->BindAxis("MoveRight", this, &APlayerInputController::MoveRight);
    InputComponent->BindAxis("Turn", this, &APlayerInputController::Turn);
    InputComponent->BindAxis("LookUp", this, &APlayerInputController::LookUp);
    
    InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputController::Jump);
    InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputController::StopJumping);
}

void APlayerInputController::MoveForward(float Value)
{
    if ((GetPawn() != nullptr) && (Value != 0.0f))
    {
        // Find out which way is forward
        const FRotator Rotation = GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get forward vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
        GetPawn()->AddMovementInput(Direction, Value);
    }
}

void APlayerInputController::MoveRight(float Value)
{
    if ((GetPawn() != nullptr) && (Value != 0.0f))
    {
        // Find out which way is right
        const FRotator Rotation = GetControlRotation();
        const FRotator YawRotation(0, Rotation.Yaw, 0);

        // Get right vector
        const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
        GetPawn()->AddMovementInput(Direction, Value);
    }
}

void APlayerInputController::Turn(float Value)
{
    // Calculate delta for this frame from the rate information
    AddYawInput(Value * BaseTurnRate * GetWorld()->GetDeltaSeconds());
}

void APlayerInputController::LookUp(float Value)
{
    // Calculate delta for this frame from the rate information
    AddPitchInput(Value * BaseLookUpRate * GetWorld()->GetDeltaSeconds());
}

void APlayerInputController::Jump()
{
    if (GetPawn() != nullptr)
    {
        GetPawn()->Jump();
    }
}

void APlayerInputController::StopJumping()
{
    if (GetPawn() != nullptr)
    {
        GetPawn()->StopJumping();
    }
}