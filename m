Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953965;
	b=rv7jyo9kTXgFpfMZO6cwvtWl8ev8wjVNWaLaJYP+9hoC8CGe4y1k552FZlZiokaNjqlD
	 LBfjXZpgikgGzCVRdpCorCycy3UEvUJ3r0SVGJ24PP4z+eYHhVvLq1t8lvP2EGTS8PKs3
	 LlLghU6fJcjZptPUWZMN0yi2OrhUrrORsY9Qk5bRepV8MNJrF16rAfCJ+U9qcJdVS7a1e
	 Jik2g9j6lK5/mj3j/BoIZMxo4xYqlG23TOgab0mnWo/TpNaasqoguMqUNxQiUKwiJ25ZY
	 mfZSFuyzFHtK34P8LGnMZ0J079DmhQxNmD5hsjB1hGP7DGj+kdmAV0vDILgzzm6/KoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953965;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T/QaRFyJG87Y80CjB4mtYNy0GeN43kxC0PVlJgFZDUA=;
	b=DtZJLE78cWUwlCSd7K5OjwDvj4nzdBY5uqXDvBdgLn0Oy9SccblUnkpvhvo8UavHNoJZ
	 1a1f9iuQlm4RgZl2bPRhsM2Ud2MKt3JRFDgb1rFh+Jr4jVc1CRQTkgr31y+QjMmfNtHlR
	 ikpRwCgRbcEwnNprPg9QtvDuzB3B8TkeAYRXUZOokkp536atH5ptPUSp6QjKMHIWXhQdl
	 SjTI8yk/LcQifnkYgJqcN9GZKG5+sIgggF9eW40/E6/JprsOf+ji57NlNBTz2RilJ2Deg
	 ebgj5xV85Qsk/ctNmrkuuVPL74Iyv7P4lc4ed0IMoDmWd0zr8bxcxBGzZ1UlrSEV8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/zfj939";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFA0606A31A;
	Fri, 11 Dec 2026 01:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/zfj939
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4451F0092B;
	Fri, 11 Dec 2026 01:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953965;
	bh=T/QaRFyJG87Y80CjB4mtYNy0GeN43kxC0PVlJgFZDUA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L/zfj9399PWpJlaMCE+dBFx6yHLp9CcWyAuUur99iGpcUF+0MiZ0cDZSYnOReVC6u
	 wJjvnnT2lYCi/i5fB4RjOtF7zQceTo88zEdO6nhNBeD/bnadsUBNCeySnm82Dg1xUP
	 bVs7POFPvI0V2Z5EIVBPBZesXIJ9XMPYkR0DG9U9pKBoSmHNK62WjQrIL6noZ2sRZT
	 DYoaX+CUTOSJHfUN0ZKyos9m/M95q9LHcOqPdGBCnBtZ41iGaukobfq0jY++oW79M3
	 hSarFp9lk1j0cNHIqbbnbEkA+zqsVIOy+gmWQkkKBABffp+06Q9Lc2Cp0J3tSwHeaW
	 C8H4IHRQRaqYg==
Date: Thu, 10 Dec 2026 19:52:43 -0600
From: Rob Herring <robh@kernel.org>
To: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
Message-ID: <20261211015243.GA122198-robh@kernel.org>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
 <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>

On Wed, Dec 09, 2026 at 02:57:30PM +0530, Gaurav Kohli wrote:
> From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
> 
> Differences in SoC packaging can be used to provide multiple SoC SKUs at
> different thermal and performance characteristics. The underlying SoC
> remains the same except for how much heat the packaging can dissipate,
> thereby influencing the critical trip point at which an SoC SKU needs to
> be throttled. This SKU-specific data is typically burned into fuses
> during manufacturing and can be read back at runtime.
> 
> Add two optional trip-point properties to describe this:
> 
>   - 'temperature-bin-millicelsius': per-bin trip temperatures, used
>     instead of 'temperature' when the trip depends on the hardware
>     revision encoded in fuses.
> 
>   - 'thermal-hw-bin': one or more bitmask groups describing the hardware
>     revisions for which a trip point is valid, modeled on the
>     'opp-supported-hw' property of the OPP framework.
> 
> Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/thermal/thermal-zones.yaml | 62 +++++++++++++++++++++-
>  1 file changed, 61 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> index 72e419124f98..f98e40a19c56 100644
> --- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> +++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
> @@ -152,6 +152,60 @@ patternProperties:
>                  situation where the trip gets constantly triggered soon after
>                  cooling action is removed.
>  
> +            temperature-bin-millicelsius:
> +              minItems: 2
> +              maxItems: 32
> +              items:
> +                minimum: -273000
> +                maximum: 200000
> +              description: |
> +                An array of integers expressing trip temperatures in
> +                millicelsius, one entry per hardware bin sub-group defined
> +                in the thermal-hw-bin property.  Each value is the trip
> +                temperature for the corresponding hardware bin.
> +
> +                Use this property instead of 'temperature' when the trip
> +                temperature depends on the SoC hardware revision as encoded
> +                in fuse values.  The platform driver reads the fuse and
> +                registers the hardware-version bitfields with the thermal
> +                zone; the framework then selects the matching entry.
> +
> +                Exactly one of 'temperature' or
> +                'temperature-bin-millicelsius' must be present in each trip
> +                node.
> +
> +            thermal-hw-bin:
> +              $ref: /schemas/types.yaml#/definitions/uint32-matrix
> +              minItems: 1
> +              maxItems: 32
> +              description: |
> +                Optional bitmask(s) describing the hardware revisions for
> +                which this trip point is valid.
> +
> +                Uses the same format and semantics as the opp-supported-hw
> +                property in the OPP framework.  The platform thermal driver
> +                provides N 32-bit values describing the hardware it is
> +                running on, in a platform-specific format.
> +                Each trip node may provide one or more groups of N 32-bit
> +                mask values.
> +
> +                The total number of 32-bit cells must be a multiple of N.
> +                Each contiguous group of N cells forms a sub-group.  A
> +                sub-group matches if, for all i in [0 .. N-1], the bitwise
> +                AND of the i-th mask and the i-th platform hardware value
> +                is non-zero.  The trip point is enabled if any sub-group
> +                matches.  If multiple sub-groups match, the first matching
> +                sub-group selects the corresponding temperature-bin-millicelsius entry.
> +
> +                When used together with 'temperature-bin-millicelsius', the number of
> +                sub-groups must equal the number of entries in
> +                'temperature-bin-millicelsius'.
> +
> +                If absent, the trip point is valid for all hardware.
> +              items:
> +                minItems: 1
> +                maxItems: 4
> +
>              type:
>                $ref: /schemas/types.yaml#/definitions/string
>                enum:
> @@ -179,8 +233,14 @@ patternProperties:
>                  The active trip type can be used to control other HW to
>                  help in cooling e.g. fans can be sped up or slowed down
>  
> +          oneOf:
> +            - required:
> +                - temperature
> +            - required:
> +                - temperature-bin-millicelsius

Sashiko is right. You should allow for both and your .dts changes should 
keep temperature so old kernels keep working.

Rob
