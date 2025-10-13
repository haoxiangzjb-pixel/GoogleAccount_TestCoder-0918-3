#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "MyPlayerInputHandler_8472.generated.h"

UCLASS(ClassGroup=(Custom), meta=(BlueprintSpawnableComponent))
class UMyPlayerInputHandler_8472 : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UMyPlayerInputHandler_8472();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Example Input Binding Functions
	void SetupInputBindings();
	void MoveForward(float Value);
	void MoveRight(float Value);
	void Jump();

private:
	// Pointer to the owning player controller
	class APlayerController* PlayerController;
};