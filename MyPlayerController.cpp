// Fill out your copyright notice in the Description page of Project Settings.

#include "MyPlayerController.h"
#include "Engine/World.h" // For GetWorld()

AMyPlayerController::AMyPlayerController()
{
	// Enable ticking
	PrimaryActorTick.bCanEverTick = true;

	// Bind input mapping functions to specific functions
	static ConstructorHelpers::FObjectFinder<UInputAction> MoveInputAction(TEXT("/Input/IA_Move"));
	if (MoveInputAction.Succeeded())
	{
		MoveAction = MoveInputAction.Object;
	}
}

void AMyPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind the input action to its function
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &AMyPlayerController::MoveForward);
	}
}

void AMyPlayerController::BeginPlay()
{
	Super::BeginPlay();
	
	// Possess the default pawn if one exists
	if (APawn* ControlledPawn = GetPawn())
	{
		// Initialization logic here
	}
}

void AMyPlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Per-frame logic here
}

void AMyPlayerController::MoveForward(const FInputActionValue& Value)
{
	// Get the value as a float (assuming single-axis input like W/S)
	float AxisValue = Value.Get<float>();

	// Get the controlled pawn
	if (APawn* ControlledPawn = GetPawn())
	{
		// Add forward movement input
		ControlledPawn->AddMovementInput(GetActorForwardVector(), AxisValue);
	}
}