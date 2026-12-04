Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382628;
	b=CE2RWzlPYz2r6R//ZTvBmkl4t8zQQGAye/vDZcmFcV7aREWEMlHwKkzZD+OrMXljTViT
	 Zz9gmR4VpMM20thP2ClrI6iVm/3Kr77QJH4pAj3Ke5uh9g/44Ho0iA/q3cCVImhH9E0xU
	 xcQq/pgkD65yKUfeBrRRV+udammRxsJrMOyDTf9VST/YcdUs0t6iPD3ndHOlUXAAIE2ht
	 0XSFhrPe9XBUqfwlNzYldWWDJTWFb/GT0EOjgWSxzeRy1tpvsv8+35rP52Pyfclawfcqp
	 HN8YJ5csuAKa3lw9bhFjN8VuDEoyF9IshmchXcfM2U08ircCnhDmdTm9Lo0AYWwIMnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382628;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RGXgXLnYwW4F8xhVLgQcLnfJUBLdKnD1MjO50THQvGs=;
	b=Lkt1ZnQLY5Y8jnjUFvh9iTvS5hRu7GtyEJ3siqcdbE39BbOJBH6rp2lU9AFt/xkmmcNO
	 Q/WdU5nMXuDWxNLWCx+EOPxmidSo2w4Z6ti4MLJqCSKoWT2p7jOxDXY40O3rLZebjOjMy
	 AXgaaqcKAFOXC3TEzZkh+y5ukQzCXPujLrqVCf2pOOr1uXggutUchDnr+1G9Ov4pIbrRz
	 ukV/toXE043Jj+10zHqNQvMumhf43W+UzR1FgUClXeipR2Sq+Y5Ltro2eh7rIuBxLaIrT
	 uej9DwE+fPS438ITlmOUtk0vg/2L1yTVcapPoY9xu3oUFWWOwXn5jxqwBcaCzRl8y9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlld3Q9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5A5606A32D;
	Fri,  4 Dec 2026 11:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlld3Q9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B5D1F00897;
	Fri,  4 Dec 2026 11:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382628;
	bh=RGXgXLnYwW4F8xhVLgQcLnfJUBLdKnD1MjO50THQvGs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jlld3Q9Yl621/IOrXVjZJaDqjqg9kbFuNCAmJP+13zveTbP1HyvBph+czSFRXI5Y9
	 5bHF1Fol6Y9kXBatsDQ82CWR9stKUe+zkUdWjThW1we+UkvHZV9yk8rY7/JohnAGXa
	 5pMZr/YZI5t6EdA6ZoKKzjVe9IWRXspWg3C3SSzzsIRLNNhIXyOBv44Ve2nSDt4Cby
	 KTQquCsYBrEi1nL/KSCFsjm8XGkOU6W87MQwgImrqDWM20Qh3KzGznROTAJ2qzfZTz
	 hdMhOH0tnPCHe5YI8JiLA4BRqLUKEaVT5HkVOIeT2k+x1USVb5fFd4wY8Ry0D+1RT8
	 hrHEzGypEVSAg==
Message-ID: <6e65c6bb-7e9d-45a6-925c-50924bf1e9c2@kernel.org>
Date: Fri, 4 Dec 2026 11:10:22 +0000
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
Subject: Re: [PATCH v2 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
 linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <b7ved7pbnolHS7_UAHgGQcxq55VpJoHtXggpdqOy4733rJhQfYz5I_O7yNVYuzkpD0lb_IN3T1JXAkaOIOfxgw==@protonmail.internalid>
 <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 07:53, Atanas Filipov wrote:
> Add the Titan camera NoC of SC7280. It is an interconnect provider for
> the camera clients, with one node per camera NoC port and one node for
> the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
> and no camera core AHB clock, and the camera NoC registers are at a
> different address.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---
>   .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++++++++++++++++
>   .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
>   2 files changed, 177 insertions(+)
>   create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
>   create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
> 
> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
> new file mode 100644
> index 000000000000..2d8bc60dd3be
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
> @@ -0,0 +1,156 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-cam-icc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm SC7280 Titan camera NoC
> +
> +maintainers:
> +  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> +
> +description:
> +  The camera NoC connects the camera blocks to the multimedia NoC and
> +  DDR. It has one node for each camera NoC port and one node for the
> +  camera AHB (config) path. Clients request bandwidth on paths that
> +  start at these nodes.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,sc7280-cam-icc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: GCC camera HF AXI clock
> +      - description: GCC camera SF AXI clock
> +      - description: CPAS AHB clock
> +      - description: camera NoC AXI clock
> +
> +  clock-names:
> +    items:
> +      - const: gcc_axi_hf
> +      - const: gcc_axi_sf
> +      - const: cpas_ahb
> +      - const: camnoc_axi

The last two should probably just be "ahb" and "axi"

> +
> +  power-domains:
> +    items:
> +      - description: Titan top GDSC
> +      - description: CX power domain, for the camera NoC clock rate
> +
> +  power-domain-names:
> +    items:
> +      - const: top
> +      - const: cx
> +
> +  operating-points-v2: true
> +
> +  opp-table:
> +    type: object
> +
> +  interconnects:
> +    items:
> +      - description: config path from the CPU to the camera config space
> +      - description: camera NoC HF port to DDR
> +      - description: camera NoC SF port to DDR
> +
> +  interconnect-names:
> +    items:
> +      - const: cfg
> +      - const: hf
> +      - const: sf
> +
> +  '#interconnect-cells':
> +    const: 2
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - power-domains
> +  - power-domain-names
> +  - operating-points-v2
> +  - interconnects
> +  - interconnect-names
> +  - '#interconnect-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
> +    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
> +    #include <dt-bindings/interconnect/qcom,icc.h>
> +    #include <dt-bindings/interconnect/qcom,sc7280.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/power/qcom,rpmhpd.h>
> +
> +    interconnect@ac9f000 {
> +        compatible = "qcom,sc7280-cam-icc";

We have "camcc" so IMO this should just be "camicc" minus the hyphenation.

Otherwise this looks pretty good to me.

---
bod
