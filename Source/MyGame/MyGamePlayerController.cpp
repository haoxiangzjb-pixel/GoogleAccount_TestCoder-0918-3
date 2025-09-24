#include "MyGamePlayerController.h"

AMyGamePlayerController::AMyGamePlayerController()
{
	// Enable ticking for this controller
	PrimaryActorTick.bCanEverTick = true;
}

void AMyGamePlayerController::SetupInputComponent()
{
	// Call the base class implementation
	Super::SetupInputComponent();

	// Bind input actions
	if (InputComponent)
	{
		// Axis mappings
		InputComponent->BindAxis("MoveForward", this, &AMyGamePlayerController::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &AMyGamePlayerController::MoveRight);
		InputComponent->BindAxis("LookUp", this, &AMyGamePlayerController::LookUp);
		InputComponent->BindAxis("Turn", this, &AMyGamePlayerController::Turn);
	}
}

void AMyGamePlayerController::MoveForward(float Value)
{
	// Add movement logic here
	if (Value != 0.0f)
	{
		// Example: Add movement input to the possessed character
		// APawn* const Pawn = GetPawn();
		// if (Pawn)
		// {
		// 	Pawn->AddMovementInput(GetActorForwardVector(), Value);
		// }
	}
}

void AMyGamePlayerController::MoveRight(float Value)
{
	// Add movement logic here
	if (Value != 0.0f)
	{
		// APawn* const Pawn = GetPawn();
		// if (Pawn)
		// {
		// 	Pawn->AddMovementInput(GetActorRightVector(), Value);
		// }
	}
}

void AMyGamePlayerController::LookUp(float Value)
{
	if (Value != 0.0f)
	{
		// Add look up/down logic here
		AddControllerPitchInput(Value);
	}
}

void AMyGamePlayerController::Turn(float Value)
{
	if (Value != 0.0f)
	{
		// Add turn logic here
		AddControllerYawInput(Value);
	}
}