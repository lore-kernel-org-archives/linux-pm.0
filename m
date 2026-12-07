Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680086;
	b=x1N91B3CxJ3eKk+MHq7XJer6EgAsAJ61GUQmBz0p2YOJqRt31SmnYZOCd5a0tMvRVmlU
	 7wOHPpzeNWIy1nUuORGaXLwwGSngxE6C9Gast4bwbDkvtPSPLp/Z6JKQGgOUdinCPwcBd
	 fnuq4wqSiwgpB/cugiDS1w+nCWSPX2bTjtskSyJ6o3tCLk7wvZT2SgR9lIVrDSOCSIng9
	 tETxqVO7uSJtl0QObGfmgwaCCurCJMTFbogWRCeuhCetTXWabqu3SBmn+BWF4gCcPNiEE
	 D+cLTgaoRztLzKa8j3SYm4Pe0WynCVIb6sJq5PfOdSt2G4btLjw8Us0xRfMtua+lu6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680086;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=2xUmAwNjHfmkK5xiTpbqcS7CG9AshPa1RO12miNDs+8=;
	b=hZ13szG+loCY4GR9NPvqrgWs7Qfw3pNLq6Qgb5LMdwUwXCxC7BRA9t29gT3eVgwZqSPj
	 3rvkkPOlXozqAEKGx8J8XvtLhQ3t2XXTaTCAdLDi6SJxvTSfFPpZiR9yt1d4X+U2ESqHp
	 qVlZyAkQLGoQQhQXaO5ItKWpytq0p9mlDCZhp3RSfqRQw7T0NCB82FRbDXi4P/NfGi8Fd
	 1J7/dfXQUgAwrd7GtfzdPN3S+AH0PbA+5iie/80bXJQYBxIPpedaBOM2w7Z/yW+CLOo6D
	 XNKhPaUR2fWlqaxiFjLPp7Rp8ncK92SrmHVrgFIC+mtV6HWnbCJyy/ZBRXHRbb73HBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=D81R4qmC;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AA0606A31D;
	Mon,  7 Dec 2026 21:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=D81R4qmC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=2xUmAwNjHfmkK5xiTpbqcS7CG9AshPa1RO12miNDs+8=; b=D81R4qmCiPbsnatWmLbvWD7v1z
	ogYjSftLXJ/P/+xQ3vI4yCfbv2IIwpRWsEpQ6SZMs5c8726+dMKb7bgoKPn0g5HNv4o12n/mMk5hY
	G65PIrbffNXB9tJ+nNDO1idOZ+VCtWIVd77+GXxICIHZFZKFI1/WasW9JJ8Em9m6xAuAcZf6u84I3
	OUOiNyO6hAqC6dNmyYacznRskWOSah4RdZkmE2mZAokh7Pxaa2LlKUeR2PY55/yDhMiTeTyqeUQv/
	glx6ETcastVS0Ru4GuIyeVBBKP62mq74V0WOMzokyJPLTGb6lhZ38O7GI6EEmCjreWyVaCDYKRebT
	12Ck/StA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Christopher Hoover <ch@murgatroid.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Christopher Hoover <ch@murgatroid.com>
Subject: Re: [PATCH 1/4] dt-bindings: rockchip-thermal: Add RK3308 compatible
Date: Mon, 07 Dec 2026 22:48:00 +0100
Message-ID: <2F69UdpSRsKrUL-DAcDrYQ@sntech.de>
In-Reply-To: <20261130060147.4048953-2-ch@murgatroid.com>
References:
 <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-2-ch@murgatroid.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Montag, 30. November 2026, 07:01:44 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Christopher Hoover:
> The RK3308 has a TSADC with two channels, compatible with the RK3328
> TSADC apart from the channel count.  It needs no GRF.
>=20
> Add the rockchip,rk3308-tsadc compatible.
>=20
> Signed-off-by: Christopher Hoover <ch@murgatroid.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


