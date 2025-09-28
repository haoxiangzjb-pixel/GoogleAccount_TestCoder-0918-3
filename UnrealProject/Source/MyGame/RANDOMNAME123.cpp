#include "MyGamePlayerController.h"
#include "Engine/World.h"

AMyGamePlayerController::AMyGamePlayerController()
{
	// Set this pawn to call Tick() every frame.
	PrimaryActorTick.bCanEverTick = true;
}

void AMyGamePlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Binding axis mappings
	InputComponent->BindAxis("MoveForward", this, &AMyGamePlayerController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &AMyGamePlayerController::MoveRight);
	InputComponent->BindAxis("LookUp", this, &AMyGamePlayerController::LookUp);
	InputComponent->BindAxis("Turn", this, &AMyGamePlayerController::Turn);

	// Binding action mappings
	InputComponent->BindAction("Jump", IE_Pressed, this, &AMyGamePlayerController::Jump);
}

void AMyGamePlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Example: Use the stored input values here if needed
	// FVector Direction = FVector(MoveForwardValue, MoveRightValue, 0.0f);
	// AddMovementInput(Direction, DeltaTime);
}

void AMyGamePlayerController::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		MoveForwardValue = Value;
		// Example: Add movement logic here
		// AddMovementInput(GetActorForwardVector(), Value);
	}
}

void AMyGamePlayerController::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		MoveRightValue = Value;
		// Example: Add movement logic here
		// AddMovementInput(GetActorRightVector(), Value);
	}
}

void AMyGamePlayerController::LookUp(float Value)
{
	// Example: Add camera look up/down logic here
	AddControllerPitchInput(Value);
}

void AMyGamePlayerController::Turn(float Value)
{
	// Example: Add camera turn logic here
	AddControllerYawInput(Value);
}

void AMyGamePlayerController::Jump()
{
	// Example: Add jump logic here
	// e.g., GetCharacter()->Jump();
}