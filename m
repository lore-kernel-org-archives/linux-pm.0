Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456414;
	b=ui3qXKasu84fHiysaNK0zvu4vh327TAIKh/LAsO2hVJquQTNSmYyVMbyiwFHRYRUlODZ
	 p57FsGaBrqjEyOCA+py1ZS48qRxMYSY3k7C8ojt4DdYCouzo2Iv3Kepq5aq4y71RsKPeK
	 QDAWUsnS61Tuuw/PwWdSVjx/MueUhqB6rnFXoSsvJMtGY2GMCD2tHoVQ5ePolpiM+sPDZ
	 6b9EKGoh0qN9Lamyq0kz7PPQC4CeNAP2No6+CqvwxsG3rdOGJazd/iFYU80xobw337KYR
	 joJuoN85lAzYOPYF4ilBGvtHj3yq+UQr94Vj9EUHZ/sn0ZZE+KpmL0qee5oVx7p3blQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456414;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=94lUN8bDDtuBa6EcsSilS3ae5elzj4LtuiDLL0V47D0=;
	b=ipx/FJKZAigx4FtFa5zlQPSLdKUwpUx1Az3hIuN+39rrRTxfAW8e5l1O2lwOPuLZpG4F
	 s7I5B9MR9Nake9dSuZ2yTtLMegVxSW8tTgR2yQPrcewQkCkxsjFoeIc3y12g2PC80z4n4
	 TVIGq88hPq7945VitmlN/CtUNWWCTzFWcIZdkaRvp3zD9tlu8JieN7ZRE1wMLCkcEuqAB
	 ZZAYgLWDDiFMyBUxGIUd1Afl2MbQzSXLx3VIJbp5IEtlXLK9GWSnLSa/DOpx581CxtPOl
	 q9KfosvKaVQfgllW+tQ2Hr8OOkJxSphoWud7i+//5OPWN26aCh6psASSUaTjSaxvZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yul2m1vx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC851606A31F;
	Mon, 28 Dec 2026 11:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yul2m1vx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418FE1F000D9;
	Mon, 28 Dec 2026 11:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456414;
	bh=94lUN8bDDtuBa6EcsSilS3ae5elzj4LtuiDLL0V47D0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yul2m1vxz8jDLPUjDztvw0CGlSeg6aHn4yl/C8zEBSsuro2CHHYs1f6n4amA7FJPf
	 4VvE6M3m8ODn9DWVDDm20xoLtDYNGK6Vihxv4R9Iob+QfsN3aRK9cPiWb/sFL9cOm3
	 TjE/+zERgBMsXmD1FWqMaWmBJmvjW4Tqp3zNT7AmJVZf8aLP2aUIs92KZPuMPiyoJh
	 ohUVK2U6j/uoZouc8KKeElKkzR0+6iImO96ytkaySDcK6Rke7opMx0W/IIqMD2iqMn
	 QFaVypwuJlxU5pcti6/vAfQyEvJYTa9WbzSUG7vhiv7HxaTsQ/krup8bZhXWUOOTh1
	 A23Yjlk8XeQ2Q==
Date: Mon, 28 Dec 2026 12:13:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, 
	Alexandre TORGUE <alexandre.torgue@foss.st.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] dt-bindings: power: st: add STM32MP PM domain
Message-ID: <20261228-ubiquitous-clay-swift-e5dec8@quoll>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
 <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
 <20261209-transparent-imported-husky-53b2bf@quoll>
 <de073fa0-f188-4a81-aefd-70f7dd0327bd@foss.st.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <de073fa0-f188-4a81-aefd-70f7dd0327bd@foss.st.com>

On Fri, Dec 11, 2026 at 07:43:22PM +0100, Patrick DELAUNAY wrote:
> > Same comments as before, as previous explanation was unreadable. Please
> > respond using "normal" email clients, so text is properly wrapped.
> >=20
> > I understand zero from this:
> > https://lore.kernel.org/lkml/7493faea-092a-412b-8332-8fd68d20057e@foss.=
st.com/
> > because it is just one big flow of text.
> >=20
> > This device does nothing, your drivers do nothing. Express the
> > dependency of devices on final power domains without intermediaries.
> >=20
>=20
>=20
> I understand your concern. Let me clarify what the D1 domain represents
> and why I added it.
>=20
> D1 is a real hardware power domain in PWR, powered by VDDCPU, and it
> includes the Cortex-A35 cluster. The corresponding power switch is
> managed by OP-TEE, not by the Linux genpd node.

Then please point me to driver code which talks with Optee when this
domain has to be turned on/off.

>=20
> STM32MP SoCs have a functional dependency: for devices assigned to
> CPU1 (the Cortex-A35 cluster), RCC provides the required clocks only
> while the cluster is active. These devices are otherwise powered by
> VDDCORE and belong to the PWR D2 domain, which is not represented in
> the Linux device tree.
>=20
> The wake-up path is separate from this clock dependency. For example,
> a USART wake-up interrupt is routed through EXTI1, which belongs to
> ret_pd. During S2Idle, ret_pd must remain active for wake-up, while
> cluster_pd should be allowed to power down so that the system can enter
> Stop1.
>=20
> With the current PSCI/genpd behavior, attaching the USART directly to
> cluster_pd also propagates its active wake-up requirement to
> cluster_pd. As a result, cluster_pd remains on and Stop1 cannot be
> entered.
>=20
> The proposed d1_pd represents only the clock dependency: the device
> depends on d1_pd, which is a child of cluster_pd. The device's wake-up
> path goes separately through EXTI1 to ret_pd. This allows ret_pd to
> remain active for wake-up without keeping cluster_pd active.
>=20
> The expected S2Idle states with the added D1 domain are:
>=20
> - When device wake-up is disabled:
>    - Device PM state: suspended
>    - d1_pd and cluster_pd: OFF
>    - EXTI wake-up: disabled
>    - ret_pd: OFF
>    - PSCI idle mode: LPLV-Stop1
>=20
> - When device wake-up is enabled:
>    - Device PM state: suspended
>    - d1_pd and cluster_pd: OFF
>    - EXTI wake-up: enabled
>    - ret_pd: ON
>    - PSCI idle mode: Stop1 or LP-Stop1
>=20
> The CPUIdle states with the added D1 domain are:
>=20
> - When the device is active:
>    - Device runtime-PM state: active
>    - Device interrupt: any
>    - d1_pd, cluster_pd and ret_pd : ON
>    - PSCI idle mode: N/A (Run)
>=20
> - When the device is suspended and its interrupt is disabled:
>    - d1_pd and cluster_pd: OFF
>    - EXTI runtime-PM state: suspended
>    - ret_pd: OFF
>    - PSCI idle mode: LPLV-Stop1
>=20
> - When the device is suspended and its interrupt is enabled:
>    - d1_pd and cluster_pd: OFF
>    - EXTI runtime-PM state: enabled
>    - ret_pd: ON
>    - PSCI idle mode: Stop1 or LP-Stop1
>=20
> In CPUIdle, the expected behavior is unchanged. In S2Idle, this
> separation allows Stop1 to remain available when the device's wake-up
> source is enabled.
>=20
> I agree that the Linux genpd node may look like an unnecessary
> intermediary. Is there a way to represent these separate clock and
> wake-up dependencies without it, using the current genpd/PSCI model?

That's long text, readable, but unfortunately way past my allocated time
for one email. So I fed it to Claude and it agrees - this does not
represent hardware and it is instead a driver workaround.

Below is Claude's slop-reply, maybe useful, maybe not:

 - In hardware, these peripherals live in D2 (VDDCORE), not D1.
   Describing them as D1 consumers is wrong for that reason alone.
 - The "clock only while the cluster is active" dependency belongs to
   RCC, or the clock provider. It isn't a power domain property of the
   peripheral.
 - If attaching wakeup devices to a PSCI cluster domain wrongly keeps it
   on, fix it in genpd or PSCI: the wakeup flag handling, or a way to
   say the wakeup path is EXTI =E2=86=92 ret_pd (for example, the EXTI or
   irqchip side holding ret_pd). Don't add a fake domain to DT to dodge
   the flag.
 - DT has to describe hardware. A node that only exists to steer Linux
   suspend policy fails that test.

Best regards,
Krzysztof

