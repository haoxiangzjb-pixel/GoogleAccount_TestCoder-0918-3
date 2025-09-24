// Copyright Epic Games, Inc. All Rights Reserved.

#include "MyPlayerController.h"
#include "Engine/World.h"


void AMyPlayerController::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Bind action events
    if (InputComponent)
    {
        InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
        InputComponent->BindAction("Fire", IE_Pressed, this, &AMyPlayerController::Fire);
    }
}

void AMyPlayerController::Jump()
{
    // Handle jump input
    UE_LOG(LogTemp, Log, TEXT("Player wants to jump!"));
}

void AMyPlayerController::Fire()
{
    // Handle fire input
    UE_LOG(LogTemp, Log, TEXT("Player wants to fire!"));
}