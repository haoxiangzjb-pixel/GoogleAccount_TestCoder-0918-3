#include "MyPlayerController.h"
#include "GameFramework/SpringArmComponent.h"
#include "Camera/CameraComponent.h"

AMyPlayerController::AMyPlayerController()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

void AMyPlayerController::BeginPlay()
{
	Super::BeginPlay();
}

void AMyPlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

void AMyPlayerController::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	check(PlayerInputComponent);

	PlayerInputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);
	PlayerInputComponent->BindAxis("LookUp", this, &AMyPlayerController::LookUp);
	PlayerInputComponent->BindAxis("Turn", this, &AMyPlayerController::Turn);
}

void AMyPlayerController::MoveForward(float Value)
{
	AddMovementInput(ForwardVector * Value);
}

void AMyPlayerController::MoveRight(float Value)
{
	AddMovementInput(RightVector * Value);
}

void AMyPlayerController::LookUp(float Value)
{
	AddControllerPitchInput(Value);
}

void AMyPlayerController::Turn(float Value)
{
	AddControllerYawInput(Value);
}