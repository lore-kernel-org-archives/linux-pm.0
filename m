Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899776;
	b=kbntaV5qZ07sL9vGaFsA6lNbgax2XfsTPJv+Hs7b8PYM2bVmHQa/HS6DzSSpc/6KYKlH
	 T4eIQ5zzVJe9p7HueDCVvs9DUCRwJTFuu5ltL6KykXUxUy2Bgvgvlra5KH6GE72YbTnEp
	 7X8ewJnz8JE/BlB0X02sAqWPEyx5YS+LjjBSPjvvKkYKFdCGoymsvdOSzHMRBp1CA2Rpp
	 2prDhKII8pHEz8eN9i+0nXDQSkLPmu+wyK9vi5xXy3780BbBTnKzmQt85AOkuf+o2xGZM
	 +iGQeFFdkhkM5EKFMY8STIoqybXSxHt+LoZr0rsuoqY83O5xrkPJPYkucAkloGEm9eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899776;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PgXRQmZpeJRpWlXi8gXvPY9JOQORZl6ywiJqwe4+8Lo=;
	b=jhVgdsCfSkc7cPicISZvkcqGUiJXvNkr7kj5MLjr+9Lb9OHe6Tx/KJ6crCEGduhE5SE9
	 F7tX1/alcqVlDqaY77mZJfwRvlywqLOsv5B9nVITQf9jcBymv0+Bdf6EZmRm6hFAccfdD
	 OgEZrhfqT4Gomy9VxgyVO8jdiPbLORyG8GsiJ3w4AXDBdbECUyYs7LSdN5mOwm5UskKwq
	 uCtcgs82rJeRyREGT+6edDW5Ss3SCI8Xm/Og1IQdKD1/xBl5ec8ibVQ4YDp1+CXSp3RwW
	 nw1vOKWdPgU9Njd8GAiUeVh2UwiwfmV/ojZGCcAJCVWdpgQQjToPWX3vNagkNZinuMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sHDNjeXm;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80F38606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sHDNjeXm
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E9D2F1476;
	Thu, 10 Dec 2026 02:49:31 -0800 (PST)
Received: from [10.57.18.105] (unknown [10.57.18.105])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B88DF3F632;
	Thu, 10 Dec 2026 02:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796899774; bh=d4YxqB4mkKkoXJ+IkDEoeGGshWqpcC9low8X9fLFufg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=sHDNjeXmgkG1PorJcik3Zl7vCHfhWmnmROD1vLJZqma2ScpUcQSrL9bkoShKgl5ic
	 MtV+zkuplkGEyckJeDycKZsX+xRsXTQc6ruVXOiB45lSkHLE5CPXAbkzlm6zVTCOud
	 iqC2z1XkPgzA/An6XmzNYTsZJFLx3jnWWqOnTNh4=
Message-ID: <aac13b5c-d968-4c56-9f4c-0342862de13e@arm.com>
Date: Thu, 10 Dec 2026 10:50:06 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 00/12] thermal: Add multi-source thermal zone
 aggregation
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
 "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
References: <20261119094706.3439040-1-daniel.lezcano@oss.qualcomm.com>
 <CAJZ5v0hpem9Zi-LUYHUZV3zt74u2oZaW17dZFZ9umW-rxMKEHg@mail.gmail.com>
 <9a87c420-4dcc-43ff-9205-066329c873e4@oss.qualcomm.com>
 <bd48a0ee-d9d8-4437-8f10-3fdd936b6334@oss.qualcomm.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <bd48a0ee-d9d8-4437-8f10-3fdd936b6334@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Daniel

On 12/9/26 08:40, Daniel Lezcano wrote:
> 
> Hi,
> 
> before starting to rework all the series, can we confirm we are ok with 
> the approach ?

You have convinced me, especially your point about embedded devices
and not relaying heavily on user space in their use cases.

Combining this into the OF and polling-only, which make sense.

(I've put some comments/acks below your points).

> 
> 
> 
> On 11/30/26 23:13, Daniel Lezcano wrote:
>>
>> Hi Rafael,
>>
>> thanks for the feedback,
>>
>> On 11/27/26 14:50, Rafael J. Wysocki (Intel) wrote:
>>> Hi Daniel,
>>>
>>> Thanks for the series, but there are questions regarding it and some
>>> of them at a very general level.  It would be good to get answers to
>>> them and some agreement on the basics before going into any details.
>>>
>>> I talked to Lukasz offline about it and we seem to have similar doubts.
>>>
>>> On Thu, Nov 19, 2026 at 10:47 AM Daniel Lezcano
>>> <daniel.lezcano@oss.qualcomm.com> wrote:
>>>>
>>>> Thermal management may need to estimate a temperature that no sensor
>>>> measures directly. For example, skin temperature can be estimated from
>>>> readings near the processor, display and battery; an internal board
>>>> region's temperature from sensors around the processor, memory and
>>>> power-management circuitry; and the temperature surrounding the battery
>>>> from readings near the battery, charging circuitry and adjacent
>>>> components.
>>>>
>>>> Each sensor's contribution depends on its location relative
>>>> to the target region and the thermal paths connecting them. A linear
>>>> regression model provides a practical approximation of these
>>>> relationships: coefficients fitted from platform measurements weight 
>>>> each
>>>> sensor's contribution, while a constant offset accounts for the 
>>>> baseline
>>>> difference between the weighted readings and the target temperature.
>>>
>>> No question about that, but it does not directly imply the necessity
>>> to do some sort of temperature aggregation in the kernel.
>>>
>>> So what's the motivation here?  Why is the kernel the right place to
>>> aggregate temperatures in the first place?
>>
>> First of all, temperature aggregation in the kernel execution context 
>> is not unprecedented as you mentioned below.
>>
>> While these examples do not establish the need for every aggregation 
>> model to be implemented in the kernel, they show that platform-defined 
>> temperature aggregation is already supported by the ACPI thermal 
>> infrastructure.
>>
>> The proposed DT-based implementation follows a similar principle, 
>> using a declarative description instead of executable AML code.
>>
>>
>>> We all know that such aggregation has been done in user space for a
>>> relatively long time, so what problem is there with that which could
>>> be addressed in the kernel in a better way?
>>
>> The motivation is not that the kernel can perform temperature 
>> aggregation better than user space, but that it can use the resulting 
>> temperature directly within its existing thermal management 
>> infrastructure.
>>
>> This is particularly relevant for embedded systems, where thermal 
>> regulation can be handled entirely by the kernel. The lack of 
>> aggregation support introduces an otherwise unnecessary dependency on 
>> user space. Moreover, feeding a user space computed temperature back 
>> into the thermal framework relies on `emul_temp`, an interface 
>> intended for debugging and testing rather than production thermal 
>> management.

Fair enough, this might address the issue there.

>>
>> Another use case is when an embedded controller performs thermal 
>> regulation but requires an aggregated temperature derived from sensors 
>> managed by the kernel. Native aggregation allows the controller driver 
>> to retrieve that temperature directly from the thermal framework, 
>> without involving user space as an intermediary.
>>
>> In both cases, kernel-side aggregation enables autonomous thermal 
>> management, independently of the availability or reliability of user 
>> space.
>>
>> This does not preclude more sophisticated thermal management 
>> strategies in user space, such as predictive thermal models, workload- 
>> aware policies or system-wide power budgeting. The intention is not to 
>> replace these mechanisms, but to avoid imposing a user space 
>> dependency when the existing kernel thermal infrastructure is sufficient.
>>
>>>> This series provides common support for aggregated thermal zones, 
>>>> allowing
>>>> estimated temperatures to benefit from the thermal framework's existing
>>>> trip handling, governors and cooling policies.
>>>
>>> What do you mean by "cooling policies" in this context, specifically?
>>
>> I was referring to the existing cooling device bindings and the 
>> ability of the thermal governors to determine the appropriate cooling 
>> states when trip points are crossed.
>>
>> "Cooling policies" is indeed redundant with "governors" and somewhat 
>> misleading.
>>
>>> In order to use the existing kernel code, the trip points and cooling
>>> devices for those aggregate thermal zones would need to be described
>>> somehow. 
>>
>> May be I'm misunderstanding but I don't see any reason to describe the 
>> trip points and cooling device bindings differently from those of a 
>> single-sensor thermal zone.
>>
>> However, mixing interrupt-driven and polling-based sensors requires 
>> particular attention. Translating aggregate trip thresholds into 
>> individual sensor thresholds is not straightforward, as the aggregate 
>> temperature may cross a trip point without any individual sensor 
>> crossing its programmed threshold.
>>
>> For this reason, I would suggest restricting aggregate thermal zones 
>> to polling for now and addressing interrupt-driven aggregation 
>> separately.
>>
>>> Also the aggregation coefficients used in this series would
>>> need to be provided to the kernel so it knows how to do the
>>> aggregation.  DT seems to be the only potentially viable source of
>>> that information, but I'm not sure how realistic it is to expect DT
>>> providers to produce sufficiently accurate information of that kind.
>>
>> Determining accurate aggregation coefficients requires platform- 
>> specific thermal characterization, regardless of whether the 
>> computation is performed in the kernel or in user space. Moving the 
>> computation to user space does not address the accuracy of the 
>> underlying model or remove the need for the platform vendor to provide 
>> that information.
>>
>> Platform vendors are also in the best position to characterize these 
>> thermal relationships, as they have knowledge of the mechanical 
>> design, sensor placement, materials and thermal paths.
>>
>>>> It has two parts: thermal
>>>> core support, which makes aggregation available independently of the
>>>> firmware interface, and OF support, which allows platforms to describe
>>>> aggregated zones in Device Tree.
>>>
>>> In my view, OF support is key here because realistically there's no
>>> other way in which the kernel can expect to get the requisite
>>> information.

agree

>>>
>>> In ACPI, it is already possible to define thermal zones based on
>>> aggregate temperatures.  It is only a matter of providing a _TMP
>>> control method doing the aggregation and defining a thermal zone
>>> around it, and there are no limitations related to linearity, the need
>>> to create a thermal zone for every sensor involved etc.  This means
>>> that on platforms using ACPI there is no real need to do temperature
>>> aggregation of the proposed kind in the OS, at least in principle.
>>>
>>> Given the above, it might be better to introduce a thermal sensor
>>> abstraction into the DT bindings and define thermal zones around those
>>> sensors individually (single-sensor) or in groups (multi-sensor or
>>> aggregate) without modifying the non-OF part of the thermal core.
>>> Wouldn't that be a viable approach?
>>
>> Yes, that's a very good point. I hadn't considered the ACPI 
>> perspective when designing the aggregation mechanism, and I agree that 
>> keeping it entirely within the OF layer makes sense.
>>
>> Interestingly, the thermal sensor abstraction is already present in 
>> the DT bindings but has never been fully implemented. Building on that 
>> abstraction would also remove the need to instantiate a thermal zone 
>> for every sensor involved in the aggregation.
>>
>> Restricting aggregate thermal zones to polling for now should further 
>> simplify the implementation.

good design point

>>
>>>> This series introduces support in the thermal core for deriving a 
>>>> zone's
>>>> temperature from a weighted combination of existing thermal zone
>>>> temperatures and a constant offset, reusing the readings already 
>>>> provided
>>>> by sensor drivers.
>>>
>>> This sounds nice, but only until you realize that whoever is going to
>>> register an aggregate thermal zone will need to know in advance which
>>> (already registered) thermal zones they want to aggregate and how
>>> exactly to do it.  This requires information very much beyond anything
>>> existing and tight control on what gets registered and when.  It may
>>> not be generally achievable, so is this not a problem?
>>
>> Yes, the registration dependencies are a valid concern, and I think 
>> your suggestion to move the aggregation to the OF layer and decouple 
>> sensors from thermal zones is a better way to address it. The 
>> dependencies would be known from the DT description, leaving the OF 
>> layer responsible for resolving them as sensors become available.
>>
>> The main difficulty with the OF-only approach is that 
>> devm_thermal_of_zone_register() tightly couples sensor registration 
>> with thermal zone creation.
>>
>> A DT may describe a single aggregate thermal zone without individual 
>> thermal zones for its contributing sensors. In that case, we need to 
>> address:
>>
>>   - Sensor registration order and creation of the aggregate zone once 
>> all sensors are available.
>>
>>   - The API return value when no individual thermal zone is created.
>>
>>   - The existing sensor callbacks relying on a thermal_zone_device 
>> pointer and its private data.
>>
>>   - The lifetime of the aggregate zone when any of its contributing 
>> sensors is unregistered.
>>
>> The challenge is to decouple sensor registration from thermal zone 
>> creation without introducing a new registration API or requiring 
>> changes to existing sensor drivers.
>>
>> One possible approach would be to maintain an internal sensor registry 
>> in the OF layer, populated through the existing 
>> devm_thermal_of_zone_register() interface. Aggregate thermal zones 
>> would be instantiated automatically once all their referenced sensors 
>> are available, regardless of their registration order.
>>
>> That is more or less the current implementation in this series except 
>> it relies on thermal zone instead of sensors directly.
>>
>> However, automatic registration prevents us from passing 
>> thermal_zone_params at registration time. We would therefore need to 
>> introduce an interface, such as thermal_zone_device_set_params(), to 
>> configure these parameters after registration, and export 
>> thermal_of_get_by_name().
>>
>> This would allow, for instance, an embedded controller driver to 
>> retrieve an automatically registered aggregate thermal zone and 
>> configure its governor to hardware_governor, independently of the 
>> sensor registration process.
>>
>>> Moreover, the linear aggregation assumption this series is based on is
>>> not generally applicable to temperature aggregation, especially in
>>> cases like skin temperature estimation mentioned above, so is this
>>> approach really sufficient to cover those use cases?
>>
>> Regarding linear regression, it is not intended to cover all 
>> temperature estimation use cases. It is a trade-off between the 
>> accuracy of the estimation and the complexity of the model. For 
>> platforms where a linear approximation has been characterized and 
>> validated over the relevant operating range, it can be sufficient for 
>> thermal regulation.

agree

>>
>>  From a physical standpoint, a weighted combination of temperatures 
>> corresponds to the steady-state solution of a thermal resistance 
>> network, assuming constant thermal conductances and boundary 
>> conditions. Linear regression provides an empirical way to identify 
>> the coefficients of this model. Introducing thermal capacitance 
>> extends the model to account for heat storage and transient thermal 
>> behavior, while preserving the original formulation as its steady- 
>> state solution. Linear aggregation is therefore a mathematically and 
>> physically consistent starting point that can be progressively refined 
>> to better approximate the actual thermal behavior of the system.
>>
>> The current implementation defaults to an arithmetic mean when no 
>> aggregation coefficients are provided.

make sense as default

>>
>> As for maximum temperature aggregation, the corresponding mitigation 
>> is already achievable through the existing cooling device arbitration 
>> mechanism. Individual thermal zones sharing the same cooling device 
>> will result in the most restrictive cooling state being applied, 
>> provided they have equivalent trip points and cooling mappings.
> 
> 


Regards,
Lukasz
