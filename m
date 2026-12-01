Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.21.61.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133419;
	b=HYvLsBHaE52k3kQ6TK2Nx98STU333sPVaW3kUYWoSGpSdkxA8DGeH4Wxw9mrp8XATSh3
	 JPQ1/yNKSdn5qKSWwU/8YFX3DeegCKIzcW6kLgwxMl8Bml/RBNUChg+NyjmSRvKdR6ctj
	 2er/qeIw9SoK3kpuKuxTWPiIeOIoPUp2IzGHCrcmEBc0GU9/S75Taf9Jioo2+OuFL8s1F
	 SRo5uSdOWwbi3Eprszu4Z6+IuilYA+pTBQNgmzf3d/uP1HMtM4MyXKJBkB/VCFynknJ+Z
	 4wQNyEuSwPCzprFDHi6RYEyXqm642EvQZTZRiu7WOXoMDifDF59gCPlnyxPB3ZYqEnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133419;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/VCh7Hq3UoXt2pCVteCbwqCsOoc2Yf2bwjhH3DN/QcA=;
	b=Ao6ioiw+U0c74+9Oogz/6HZQd++idIAzt/YkM2Yk9Kg0UrQ3XG+Kg1/hFr8A0d/Zm6rP
	 xPeg56iOlPpN4LnZ6e1s1UbU+5GYACBj2/kpcj4Vlqd8+K6Pc0STjiHywE87gd+tZP6eR
	 AyfcHwYJAZKLTleE5N/jIY7cSisVPQMaEMee4hjXKL8zudZs4UsZ/L1I9zpWf3gYzdNKl
	 N3MNT//HtDXUOCsPpgRHshVq03Wz5NRqoTasJV5qSN50fMaqLlDsLZ5nXkxjpMU84edSE
	 ROjMX0CSIhH1gDJj0BNFjHufSt7kSa0k9bchASZxBzbIY2x2EuMBlOw9JFPzmg9W63g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aliel.fr;
	spf=pass smtp.mailfrom=aliel.fr;
	dkim=pass header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=courrier-s1 header.b=NP3yny4O;
	arc=none smtp.remote-ip=65.21.61.41
Received: from courrier.aliel.fr (courrier.aliel.fr [65.21.61.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F44606A325;
	Tue,  1 Dec 2026 13:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F44606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aliel.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aliel.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=courrier-s1 header.b=NP3yny4O
Message-ID: <ff8689a0-01a6-4165-8652-bd189b4b0689@aliel.fr>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aliel.fr;
	s=courrier-s1; t=1796133410;
	bh=k/6UHGJloP2AMUA7IdvRg10Ket/jtSueifv03NXR5cM=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To;
	b=NP3yny4OdX4mQXXLn+TdFA3NuQelc0M+M5GXxhAH8DATOdos18SWc8NgM0bkIwJWj
	 idv26OcWbwlXX0DQImQEARYb+nec+lYgdv8FcGPm/yopYrhRfCxuJZxjasw7x06f/n
	 2CefFCHf+IMFZcX5zPjbsT7qB5XCYE56jPERiiEI=
Date: Tue, 1 Dec 2026 14:56:17 +0100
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
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH v5 02/12] dt-bindings: phy: amlogic: document the Amlogic
 Meson HDMI TX PHY
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr>
 <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
 <20261130143715.GA412731-robh@kernel.org>
Content-Language: en-US
In-Reply-To: <20261130143715.GA412731-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 15:37, Rob Herring wrote:
> On Fri, Nov 27, 2026 at 04:27:03PM +0100, Ronald Claveau wrote:
>> Add a YAML binding for the HDMI TX PHY found on Amlogic Meson SoCs.
>> It covers the GXBB, GXL and G12A variants, which are described by
>> their own compatible strings:
>>
>>   - amlogic,meson-gxbb-hdmi-tx-phy
>>   - amlogic,meson-gxl-hdmi-tx-phy
>>   - amlogic,meson-g12a-hdmi-tx-phy
>>
>> The PHY is a child of the HHI system controller.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>  .../bindings/phy/amlogic,meson-hdmi-tx-phy.yaml    | 33 ++++++++++++++++++++++
>>  1 file changed, 33 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> new file mode 100644
>> index 000000000000..c5dd1036c375
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> @@ -0,0 +1,33 @@
>> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Amlogic HDMI TX PHY
>> +
>> +maintainers:
>> +  - Ronald Claveau <linux-kernel-dev@aliel.fr>
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - amlogic,meson-gxbb-hdmi-tx-phy
>> +      - amlogic,meson-gxl-hdmi-tx-phy
>> +      - amlogic,meson-g12a-hdmi-tx-phy
>> +
>> +  "#phy-cells":
>> +    const: 0
> 
> You have no resources here. Make the parent node the phy provider. You 
> can use a auxillary device if you need a separate driver.
> 

Thank you for the feedback, I will send a new proposal accordingly.

> Rob
> 


-- 
Best regards,
Ronald
