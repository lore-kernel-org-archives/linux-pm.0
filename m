Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903017;
	b=ZM17Qy3Er0DLh7aTThOxrco1X38uTGI+zAeE8TWEO/7Bj95/BjBl9pYBoUubIoyWQ/nD
	 hiK2KZgWaYwPTVMt/a8kCMy5vkazzFWFPiUEZNbDWtitAfuN87sKSyNhT5pAQlW7hnyEL
	 W5rG0gWGGUCD23qODBlAYuSG4PWREOXSNPBz1vG9sJ4YZmd/r1WDhV+DTpCbpN9drpx4D
	 ISIWPr6C1KUMH/ihncYjEp8uT8xFfwWYgine5+vpASdc6872DWdFbMyRsEcL7IwXp8K2n
	 E3ciQEN9/Vg2Qr/pKleSL+LrBKfxGrykOqZir9NXS/4q693M7w7zJuXyDyYKl6KdQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903017;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LxHom6lURsuYIYMuOMNAt66ry7f5BovRrQbeohPj8zc=;
	b=IOnKVjGNbpGJrBhOuk0JWukogulUSfyWDwFu443tdOCJflu61MKVwKpHybjwfDWHYecA
	 kWNIxD61F42GZZ1eamcN++SPW5Q5X4w5kIH0ZnWnkvx8junv/Qubp2xlsSaoc7Jrz1/+3
	 dgNTOfjUx5R+TMm5GCRykPk5TBzRCBp8sk+X9NM7lBAI/qQcRFTnyUlZ1DCvGGnhRTzd2
	 YaOJ0br42XYnoHTOcp3DPc2kWmlfRhq5S9FqXiFrqpU8W/Ta1mVfqdjPL8caAexm4+xH+
	 mKR8Lj/QMPbcdb41dT2Nye8N/764ouHB67z61sLQoIRdlYpprU8vCbE4X/TZNCPC61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbJ2OT05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B775606A337;
	Sat, 28 Nov 2026 21:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbJ2OT05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C721F00926;
	Sat, 28 Nov 2026 21:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903016;
	bh=LxHom6lURsuYIYMuOMNAt66ry7f5BovRrQbeohPj8zc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FbJ2OT05pcFZxonVtMqIPyDJpgwgQwaRpj2K6RiY5lbe8ww/gJhEsW0hzOKCowoAH
	 WBluBc4deFHhc2sS5YK7VHFId3X4ZsgUGV2hs+2RFBL2728dk0rhnyArnALny+9axL
	 LuZjdZ2AaR8/IX82gsYQbkvO2aBdmgIhduCFBSvq+ZMGEc5+Wliymzkr7LgyS1bIf4
	 NyFtNIOw6I+wbhVYl8LXpCyhlLYbwQxr3MApEzh6hCo7LK9oS7xXASzivkTUkqXiok
	 6vwC2qDWZkeWKTlJAP6IpQbR/Uq2JJzDwUbc6CbXlUEIta9Xf1+Nk28QjeQfzMWXxJ
	 YS1PXjJGSUFdw==
Received: by venus (Postfix, from userid 1000)
	id EC34818004A; Sat, 28 Nov 2026 22:56:54 +0100 (CET)
Date: Sat, 28 Nov 2026 22:56:54 +0100
From: Sebastian Reichel <sre@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	"Rob Herring (Arm)" <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v1 1/1] dt-bindings: power: supply: maxim,max8903:
 Document MAX8922L and RT9524
Message-ID: <awtODF0eJU2Ri7ge@venus>
References: <20260930072450.61836-1-clamor95@gmail.com>
 <20260930072450.61836-2-clamor95@gmail.com>
 <179305276926.4032096.5720095014424223708.robh@kernel.org>
 <CAPVz0n3-63X8fQbohNERGJMdytfpqRGSOPOMoNRpWxgmMaMrUw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPVz0n3-63X8fQbohNERGJMdytfpqRGSOPOMoNRpWxgmMaMrUw@mail.gmail.com>

Hi,

On Sun, Nov 22, 2026 at 09:33:36AM +0200, Svyatoslav Ryhel wrote:
> вт, 27 жовт. 2026 р. о 00:12 Rob Herring (Arm) <robh@kernel.org> пише:
> >
> >
> > On Wed, 30 Sep 2026 10:24:50 +0300, Svyatoslav Ryhel wrote:
> > > Document MAX8922L and RT9524, which use a similar charging control pattern
> > > to the MAX8903. The MAX8903 is set as a fallback for both chips. No driver
> > > changes are required.
> > >
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  .../bindings/power/supply/maxim,max8903.yaml           | 10 +++++++++-
> > >  1 file changed, 9 insertions(+), 1 deletion(-)
> > >
> >
> > Acked-by: Rob Herring (Arm) <robh@kernel.org>
> >
> 
> Hello Sebastian! May you please pick this change, it is schema
> adjustment only and Rob Acked it. Thank you.

https://lore.kernel.org/linux-pm/179418737983.1255445.14225085624677725079.b4-ty@b4/

Greetings,

-- Sebastian
