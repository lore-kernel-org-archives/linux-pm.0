Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893816;
	b=tWxAOTtrzVAGtomc0jo3036uBgzJTQr5Wb3Z4I4x1vFkk8MKGdq1KAVec5WUIhyUqGgC
	 fFbWuWxpVCYrPFn1lpcOImqBLzdHYfkXP/Fsx1uuVkVbgook0ZC+l4NtHKdNl1AP1K9HE
	 xA7j+8VytMPhWoqoPZDGtGgyA/yat8XyCZIcOEAPXdG9ub/lNXXQzdguqraaucb7g+OOa
	 okG6t6dABfrpahz8NDLMEu5xA1W9t9bJoJbtmY19hpRTW245kmZzSxnrlcbvuU0+tHoQY
	 pHWgr92dg/Ej50m9biGqzYwWJ2hPcsCUc8GERFi+5tuo6NVetH1fcvP9YRbudA4BToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893816;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=wq8wrFlBqrD2A/WoUtk7KKKoT4gLGRAUgSYWo+4MXlc=;
	b=vsf/LRHIKOyQztDBK2/JoES+XmbWtDrY5beGYKd6CEuvrTYNpU2mbOEsUO+jtBD5BBIj
	 ugCgoLSY37zm3bF6pt47BkarNQH3qW0uyahDmG1gCceZNEZzGTtvZ5PG/iE+Q40281WtM
	 QTQMY7COWDcq87LKt3AtrVredHe6L3wTfdLS5W4yPjAK5SY6Gw/LEXXTDkuWDLtyuZxF8
	 h3czCmaWHH0KTxg2agxD0a2Na8VIOIPH8Sd+Km7S2QZ3Ws3NRS/rmmwbFpzyL0IjYlx4T
	 BGTLG1N73ZzESG7mzvLWF1fM6VAiYGDbENuPiJPCh1+MVHTK7KfqD5FoanDJp1EspPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bYFgRkx4;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0099606A329;
	Thu, 10 Dec 2026 09:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0099606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bYFgRkx4
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jlRk33XVGzKpB2;
	Thu, 10 Dec 2026 10:10:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796893804;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wq8wrFlBqrD2A/WoUtk7KKKoT4gLGRAUgSYWo+4MXlc=;
	b=bYFgRkx4sKwaCEB4mSRUTlvXwcUUOuFHA6jzNziE2p5omj/VfteQD7JzL5hNssRIWQ4De6
	ZsMxkPeniNoebTb3F5GFab/sl1LB4F1SeRk6mysE/K/9Q8chfUlSEKeSVAZbUuus2wSFOT
	2IcbmmrSo01uPbn1tZQ3ZWk3nNccxXsRmi+edJqQcpxK/20rlexofOZB/4w2wW8/lIrOqa
	eS2tYHch/HqPapkKqzoPeoMAswyNrLuw40QhMZTVR+3CpzrrAjE+WXYqRoPVeFIn00OAK8
	uoaNRlMvMbZ1pkMvLIxudZW8Y0gdf09bW3Ohu7f3RuJhU3nUExcxZDoPEpK8cQ==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 17:09:36 +0800
Message-Id: <DNGXOL48GUTL.120GOBLLD2STI@mailbox.org>
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Jiayu Du" <duge1256@gmail.com>, <daniel.lezcano@kernel.org>,
 <rafael@kernel.org>
Cc: <rui.zhang@intel.com>, <lukasz.luba@arm.com>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <dlan@kernel.org>,
 <troy.mitchell@linux.spacemit.com>, <pjw@kernel.org>, <palmer@dabbelt.com>,
 <aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <p.zabel@pengutronix.de>,
 <me@ziyao.cc>, <linux.amoon@gmail.com>, <shuwei.wu@mailbox.org>,
 <linux-pm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <ipedrosa@redhat.com>,
 <aurelien@aurel32.net>, <srini@kernel.org>
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
X-Mailer: aerc 0.21.0
References: <20261204142313.137015-1-duge1256@gmail.com>
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
X-MBO-RS-ID: 8810c2b880dae3aa584
X-MBO-RS-META: brs7os6ac4ekdzo8tb4dh6g15ectsqkx

Hi Jiayu,

On Fri Dec 4, 2026 at 10:23 PM CST, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> It exposes seven on-die sensors for the SoC, VPU, GPU and four CPU
> clusters through the thermal and hwmon interfaces. It does not add
> thermal trips, cooling maps or interrupt-driven updates.
>
> This series depends on the K3 eFuse v4 series [1], which provides the
> NVMEM driver and the primary and backup voltage reference calibration
> cells.
>
> Tested on a SpacemiT K3 COM260 Kit after a cold boot. All seven channels
> reported temperatures through both the thermal and hwmon interfaces.
> The test kernel also included the separate SoC information patches,
> which are not required by this series.
>
> TSEN CFG bits 25/26 still need clarification. After enabling the sensors,
> the downstream driver [2] sets both bits, reads back CFG, clears both
> bits and reads it back again. This RFC leaves those bits unchanged.
> I have asked SpacemiT what these bits control, whether this sequence is
> required, and whether there are any timing or readback requirements.
> I am waiting for their reply.
>
> Feedback on the initialization sequence and testing on other K3 boards,
> including the Pico-ITX, would be welcome.
>
> [1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.c=
om/
> [2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/=
thermal/k3-thermal.c#L242-L251
>
> Jiayu Du (3):
>   dt-bindings: thermal: Add SpacemiT K3 temperature sensor
>   thermal/drivers/spacemit/k3: Add temperature sensor support
>   riscv: dts: spacemit: Describe K3 temperature monitoring
>
>  .../bindings/thermal/spacemit,k3-tsensor.yaml |  82 +++++++
>  MAINTAINERS                                   |   6 +
>  arch/riscv/boot/dts/spacemit/k3.dtsi          |  51 ++++
>  drivers/thermal/spacemit/Kconfig              |  11 +
>  drivers/thermal/spacemit/Makefile             |   1 +
>  drivers/thermal/spacemit/k3_tsensor.c         | 224 ++++++++++++++++++
>  6 files changed, 375 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3=
-tsensor.yaml
>  create mode 100644 drivers/thermal/spacemit/k3_tsensor.c
>
>
> base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
> prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
> prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
> prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01

Tested on SpacemiT K3 Pico-ITX board running mainline kernel 7.4.0-rc6.
All seven thermal zones reported temperatures between 22.5 and 26.4 =C2=B0C=
.

~ # grep -H . /sys/class/thermal/thermal_zone*/type
/sys/class/thermal/thermal_zone0/type:soc-thermal
/sys/class/thermal/thermal_zone1/type:vpu-thermal
/sys/class/thermal/thermal_zone2/type:gpu-thermal
/sys/class/thermal/thermal_zone3/type:cluster0-thermal
/sys/class/thermal/thermal_zone4/type:cluster1-thermal
/sys/class/thermal/thermal_zone5/type:cluster2-thermal
/sys/class/thermal/thermal_zone6/type:cluster3-thermal

~ # grep -H . /sys/class/thermal/thermal_zone*/temp
/sys/class/thermal/thermal_zone0/temp:24750
/sys/class/thermal/thermal_zone1/temp:22500
/sys/class/thermal/thermal_zone2/temp:25750
/sys/class/thermal/thermal_zone3/temp:26375
/sys/class/thermal/thermal_zone4/temp:23125
/sys/class/thermal/thermal_zone5/temp:24750
/sys/class/thermal/thermal_zone6/temp:23375

Thanks!

Tested-by: Shuwei Wu <shuwei.wu@mailbox.org>
