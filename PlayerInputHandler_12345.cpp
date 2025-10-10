// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler_12345.h"
#include "Engine/Engine.h"

void APlayerControllerExample::BeginPlay()
{
	Super::BeginPlay();
	
	// Example of logging when the player controller starts
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 5.0f, FColor::Green, TEXT("Player Controller Started!"));
	}
}

void APlayerControllerExample::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

void APlayerControllerExample::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Example binding for axis mappings (these names must match your project's Input Settings)
	InputComponent->BindAxis("MoveForward", this, &APlayerControllerExample::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &APlayerControllerExample::MoveRight);
	InputComponent->BindAxis("LookUp", this, &APlayerControllerExample::LookUp);
	InputComponent->BindAxis("Turn", this, &APlayerControllerExample::Turn);
}

void APlayerControllerExample::MoveForward(float Value)
{
	// Handle forward/backward movement input
	// Example: APawn* ControlledPawn = GetPawn();
	// if (ControlledPawn)
	// {
	//     ControlledPawn->AddMovementInput(GetPawn()->GetActorForwardVector(), Value);
	// }
}

void APlayerControllerExample::MoveRight(float Value)
{
	// Handle right/left movement input
	// Example: APawn* ControlledPawn = GetPawn();
	// if (ControlledPawn)
	// {
	//     ControlledPawn->AddMovementInput(GetPawn()->GetActorRightVector(), Value);
	// }
}

void APlayerControllerExample::LookUp(float Value)
{
	// Handle look up/down input
	// Example: AddControllerPitchInput(Value);
}

void APlayerControllerExample::Turn(float Value)
{
	// Handle turn left/right input
	// Example: AddControllerYawInput(Value);
}