#include "MyGamePlayerController.h"
#include "Engine/World.h"

AMyGamePlayerController::AMyGamePlayerController()
{
	// Enable ticking for this component.
	PrimaryActorTick.bCanEverTick = true;
}

void AMyGamePlayerController::SetupInputComponent()
{
	// Call the base class implementation.
	Super::SetupInputComponent();

	// Bind input actions.
	check(InputComponent);

	InputComponent->BindAxis("MoveForward", this, &AMyGamePlayerController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &AMyGamePlayerController::MoveRight);
	InputComponent->BindAxis("LookUp", this, &AMyGamePlayerController::LookUp);
	InputComponent->BindAxis("Turn", this, &AMyGamePlayerController::Turn);
	InputComponent->BindAction("Jump", IE_Pressed, this, &AMyGamePlayerController::Jump);
}

void AMyGamePlayerController::MoveForward(float Value)
{
	MoveForwardInput = Value;
	// Add logic here to move the pawn forward/backward.
	// Example: GetPawn()->AddMovementInput(GetPawn()->GetActorForwardVector(), Value);
}

void AMyGamePlayerController::MoveRight(float Value)
{
	MoveRightInput = Value;
	// Add logic here to move the pawn right/left.
	// Example: GetPawn()->AddMovementInput(GetPawn()->GetActorRightVector(), Value);
}

void AMyGamePlayerController::LookUp(float Value)
{
	LookUpInput = Value;
	// Add logic here to look up/down.
	// Example: AddControllerPitchInput(Value);
}

void AMyGamePlayerController::Turn(float Value)
{
	TurnInput = Value;
	// Add logic here to turn left/right.
	// Example: AddControllerYawInput(Value);
}

void AMyGamePlayerController::Jump()
{
	// Add logic here for jumping.
	// Example: GetPawn()->Jump();
}