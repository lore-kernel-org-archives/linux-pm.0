Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657430;
	b=F3yAa9W1jmerejXAlmv0ugoezcwRHsdXSLRGBxC/O6H9KpA5nMsSpUy2agEFnotHw2Dq
	 ShuoE14B+xJ+RQ6awaqm02PAGb8+sX4y96Zf7i7zcSAqCHd4pvjDHeBueu395djGzEUIX
	 vWE2ApQJXSxVMeCy3wS8EL7ZzGAHoE8u7Bc6xNt8iK2mNoZ8vu/oH47tL+eU0z1HQ2Sj3
	 74TZ5X1DPDr7By2AS+bk/wO7ofh/iqhZ3ObKewD2z7VbDNoIklZfKsC1E+wNGxP3GVYp+
	 VFvuG4Lm5pBYssfTsfu8LmhMO3AfcNmR6Q69/LRnXGlVawz/pscDdK6fK6lH/FiuJfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657430;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YD5A/9wwE1sHzC9KNjixZjB/Hq9Md8sNyDrPeQG157w=;
	b=yRDVVRf1T4i9VF95YF2IS8aP27nUsGM6kzkTq/2vC9YHWWdioCP6P1C3W3IS5HLmuTKe
	 txE3wmZO8gQAvzbtIrUoP/2+wgPzydix00xnIiYs7xIpz24CoIcs062m6fb7FyR9nHOiu
	 OyHrZZYltIKM4y+OpVP5/7VPed0p9qQgjzYTi2HiiXJkEucj+xqzA+MR5SQxqzd7xY59m
	 kRVgg7mfz2ExldImPBK8Dqu15Pd7PTm7wzL/oqtu+QtS0Bbq8aD8TGPUfykD7LudhoJ7x
	 UQ80M8v3mFGl1lz6PaCw9hzv+QPEia94PG8eXcraFCo0GTPYUC17uLr4YCq0qUofYXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GARjN68U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B14606A68E;
	Mon,  7 Dec 2026 15:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GARjN68U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE5211F00936;
	Mon,  7 Dec 2026 15:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657430;
	bh=YD5A/9wwE1sHzC9KNjixZjB/Hq9Md8sNyDrPeQG157w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GARjN68UXzICaAT4/ljXIAaP1DrK/KNnIx85aUl4SqoJwYFmbc7r7mF58HjpSHeBw
	 w3BtaYs53QxqVy+6haeoskIWQgUZAnrJ9ix8cH34Eest7s95ol/8KGWi3cznyLoLq1
	 v4bFOl6gJL9k7cTVxqI+bZOQIiYlwpuORZn99H3sS8U2DBYa1ip9GQpeZRSqStb7rB
	 aV5tQUzwYtZFxBCuj2pb2wsZlifwznIBJ160qVHYy/KDP6hL/z5049SDmJkxbmvSIx
	 s9tz+b4Rka3khtE2fTDdLCCbWP+0rGCGBsU7wUOtw4hcNiT9c6R+xa3qLHSp3N1pju
	 b3fziRTLNQ+Tg==
Date: Mon, 7 Dec 2026 09:30:27 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>, linux-pm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org, Zhang Rui <rui.zhang@intel.com>,
	devicetree@vger.kernel.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Abel Vesa <abelvesa@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>,
	linux-pci@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH 2/4] dt-bindings: PCI: qcom,pcie-x1e80100: Add
 qcom,pcie-recalibration-thermal-zones
Message-ID: <179665742687.269131.12199957037025919958.robh@kernel.org>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-2-b93a9feae156@oss.qualcomm.com>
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
In-Reply-To: <20261125-glymur-thermal-fix-v1-2-b93a9feae156@oss.qualcomm.com>


On Wed, 25 Nov 2026 11:17:42 +0100, Manivannan Sadhasivam wrote:
> Some PCIe PHY instances on SoCs like Glymur benefit from periodic
> recalibration to compensate for temperature-related drift and maintain
> stable link operation. Otherwise there is a potential for a link drop. The
> recalibration is performed by the hardware during a PCIe link speed
> switch, which the driver initiates once the temperature change on a
> polled sensor exceeds the defined threshold. For this purpose, the driver
> needs to know which sensors track the PHY temperature and the drift
> temperature.
> 
> So introduce a new property 'qcom,pcie-recalibration-thermal-zones' to
> specify the tuples of thermal zone phandle and the drift temperature in
> millidegree Celsius to be monitored by the driver, and allow it only for
> Glymur, which is the only SoC needing it so far.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  .../bindings/pci/qcom,pcie-x1e80100.yaml           | 31 ++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

