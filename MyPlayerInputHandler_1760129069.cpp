#include "MyPlayerInputHandler.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"

AMyPlayerInputHandler::AMyPlayerInputHandler()
{
}

void AMyPlayerInputHandler::SetupInputComponent()
{
	// Call the base class implementation
	Super::SetupInputComponent();

	// Get the Enhanced Input Component
	if (UEnhancedInputComponent* PlayerInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Bind input actions here if using Enhanced Input
		// Example:
		// PlayerInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &AMyPlayerInputHandler::MoveForward);
		// PlayerInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &AMyPlayerInputHandler::MoveRight);
		// PlayerInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &AMyPlayerInputHandler::LookUp);
		// PlayerInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &AMyPlayerInputHandler::Turn);
	}
}

void AMyPlayerInputHandler::MoveForward(float Value)
{
	// Add forward movement logic here
}

void AMyPlayerInputHandler::MoveRight(float Value)
{
	// Add right movement logic here
}

void AMyPlayerInputHandler::LookUp(float Value)
{
	// Add look up logic here
}

void AMyPlayerInputHandler::Turn(float Value)
{
	// Add turn logic here
}