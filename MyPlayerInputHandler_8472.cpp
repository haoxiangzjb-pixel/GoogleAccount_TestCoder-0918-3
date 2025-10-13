#include "MyPlayerInputHandler_8472.h"
#include "Engine/Engine.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"

// Sets default values for this component's properties
UMyPlayerInputHandler_8472::UMyPlayerInputHandler_8472()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.  You can turn these features
	// off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;

	// ...
}


// Called when the game starts
void UMyPlayerInputHandler_8472::BeginPlay()
{
	Super::BeginPlay();

	// Get the owning character and player controller
	ACharacter* OwnerCharacter = Cast<ACharacter>(GetOwner());
	if (OwnerCharacter)
	{
		PlayerController = Cast<APlayerController>(OwnerCharacter->GetController());
		if (PlayerController)
		{
			SetupInputBindings();
		}
	}

	// ...
}

// Called every frame
void UMyPlayerInputHandler_8472::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

void UMyPlayerInputHandler_8472::SetupInputBindings()
{
	if (!PlayerController) return;

	// Example Input Bindings
	// Assuming you have an Input Mapping Context set up in your project settings
	// PlayerController->InputComponent->BindAxis("MoveForward", this, &UMyPlayerInputHandler_8472::MoveForward);
	// PlayerController->InputComponent->BindAxis("MoveRight", this, &UMyPlayerInputHandler_8472::MoveRight);
	// PlayerController->InputComponent->BindAction("Jump", IE_Pressed, this, &UMyPlayerInputHandler_8472::Jump);
}

void UMyPlayerInputHandler_8472::MoveForward(float Value)
{
	if (FMath::Abs(Value) > 0.1f)
	{
		// Example: Add movement input to the owning character
		ACharacter* OwnerCharacter = Cast<ACharacter>(GetOwner());
		if (OwnerCharacter)
		{
			OwnerCharacter->AddMovementInput(OwnerCharacter->GetActorForwardVector(), Value);
		}
	}
}

void UMyPlayerInputHandler_8472::MoveRight(float Value)
{
	if (FMath::Abs(Value) > 0.1f)
	{
		// Example: Add movement input to the owning character
		ACharacter* OwnerCharacter = Cast<ACharacter>(GetOwner());
		if (OwnerCharacter)
		{
			OwnerCharacter->AddMovementInput(OwnerCharacter->GetActorRightVector(), Value);
		}
	}
}

void UMyPlayerInputHandler_8472::Jump()
{
	// Example: Call the jump function on the owning character
	ACharacter* OwnerCharacter = Cast<ACharacter>(GetOwner());
	if (OwnerCharacter)
	{
		OwnerCharacter->Jump();
	}
}