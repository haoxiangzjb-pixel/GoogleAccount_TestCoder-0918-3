// PlayerInputHandler_H4tjlqyH.cpp
#include "PlayerInputHandler_H4tjlqyH.h"
#include "GameFramework/Pawn.h"
#include "GameFramework/Controller.h"
#include "Components/InputComponent.h"

// Constructor
APlayerInputHandler_H4tjlqyH::APlayerInputHandler_H4tjlqyH()
{
	// Set this controller to call Tick() every frame
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_H4tjlqyH::BeginPlay()
{
	Super::BeginPlay();
}

// Called every frame
void APlayerInputHandler_H4tjlqyH::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler_H4tjlqyH::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind movement events
	InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler_H4tjlqyH::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler_H4tjlqyH::MoveRight);
	InputComponent->BindAxis("Turn", this, &APlayerInputHandler_H4tjlqyH::Turn);
	InputComponent->BindAxis("LookUp", this, &APlayerInputHandler_H4tjlqyH::LookUp);

	// Bind action events
	InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler_H4tjlqyH::Jump);
	InputComponent->BindAction("Jump", IE_Released, this, &APlayerInputHandler_H4tjlqyH::StopJumping);
}

// Movement functions
void APlayerInputHandler_H4tjlqyH::MoveForward(float Value)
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

void APlayerInputHandler_H4tjlqyH::MoveRight(float Value)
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

void APlayerInputHandler_H4tjlqyH::Turn(float Rate)
{
	// Calculate delta for this frame from the rate information
	AddYawInput(Rate * BaseTurnRate * GetWorld()->GetDeltaSeconds());
}

void APlayerInputHandler_H4tjlqyH::LookUp(float Rate)
{
	// Calculate delta for this frame from the rate information
	AddPitchInput(Rate * BaseLookUpRate * GetWorld()->GetDeltaSeconds());
}

void APlayerInputHandler_H4tjlqyH::Jump()
{
	if (GetPawn() != nullptr)
	{
		GetPawn()->Jump();
	}
}

void APlayerInputHandler_H4tjlqyH::StopJumping()
{
	if (GetPawn() != nullptr)
	{
		GetPawn()->StopJumping();
	}
}