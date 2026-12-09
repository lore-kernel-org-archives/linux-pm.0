Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799412;
	b=iSiXfV8yf0XHRmsv2iCvSLhS8S66DDQ4KEHWBjfcGDslwxpxiBw01LoGCF8mP2LTiwoS
	 XsETkT0muP0n9XB4BSX+eLXTJnqM0sXY6VVNmXAJPWRaHz1lvMi6+9GwRsGHPjauhQSld
	 1VDWHtrkLkKR/bSrVxsWRyKOWSWfOUQ1nQFp975pePyadANrgNjSCZV0w+N3LC7u0QTrK
	 SiWximuvcA8x/cO1ipR2VZaaxpYtaYTrGHPzlOZ18voyl1pjthRDRZ7cAHyIPCu9L0ofv
	 huwDJMA12GnjXL36RVKlntq/SSq6Plw+nMf8sj0lvVIAmgdLGcGrK+sFcuNCGO1+4ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799412;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OcYFxeqNb572QZHkaXRgRMe7/RGKqL29OBRLaHmrI3E=;
	b=yWacVVXUlpxZsarDh/JstJwr8jlyEhBx7VErR2atkrRkaX9YI83ylz2AZ21tjorIdDF/
	 NspDJy2RaFrxHSBUYkv/HXzaiZsabBbNdyWgRLrrKC5rshPwcQhkIAoBREhyhzyyAgLqo
	 X2R+4v8KQU/rdCgBOkn5bYh90dIIec2WqWF31niMOe2vSiRHCV645EmphEhKX/qazjAsq
	 cHWdyQOGa+1XkhSOc2jvVyLkFtsEz/GqsU8escDq3sPaMGaxmsRH/4jF1WjxEVeedAcLY
	 R0LOwF9Y8zrydSQi5tQj1Sfnl0H9+nOPzsW1Mj8EItQT66agFvl5ykuUX0kg3HgLMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k34uCfCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5093606A32D;
	Wed,  9 Dec 2026 06:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k34uCfCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6011F00A1C;
	Wed,  9 Dec 2026 06:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799411;
	bh=OcYFxeqNb572QZHkaXRgRMe7/RGKqL29OBRLaHmrI3E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k34uCfCvY8ot5BFNqaGCKyAOgdrm51pho78iOsdVbOHlJhO8vX1HEbT+XlI5zFxmR
	 KatCC9IhTAqcKOixgbONiBHJgHJRkl1BoJnpAG4K8HceNTfXSJHkk8T1FhnBf3H6e2
	 ltegC6mYkVJAIXrlS9y7aqNQivOydCLIYSmhUrUkAawJBZxT7uh21DaNTmXXRYEe3b
	 GOveOI7y5FgEkALeLi4i4H0uhNWm7F+zzX8Q8UO5XPWtmoJ48lUSG4IIxDstkbmFkZ
	 3XFc3/xyMKRBnw8CN+F14KT/G5P1WQWrlEvMFTXCTZn8BmCmDmsGyrhCDmEAMYsJth
	 ElDM8fVPdwb2g==
Date: Wed, 9 Dec 2026 06:56:44 +0000
From: Yixun Lan <dlan@kernel.org>
To: Stefan =?utf-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	spacemit@lists.linux.dev, Icenowy Zheng <uwu@icenowy.me>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via
 device link
Message-ID: <20261209065644-GKB92780@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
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
In-Reply-To: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>

Hi Stefan,

On 22:33 Tue 01 Dec     , Stefan D=C3=B6singer wrote:
> Hi,
>=20
> Am Donnerstag, 12. November 2026, 10:45:43 Ostafrikanische Zeit schrieb Y=
ixun=20
> Lan:
> > Connect downstream Power Domain consumer with the supplier through
> > the device link API, So when the pmdomain driver is unloaded or unbinde=
d,
> > the consumer can be automatically notified and purged gracefully.
>=20
> I ran into the same issue with the zx297520v3 pmdomain driver I submitted=
 [0].
>=20
No, it's not the same issue..

The problem I'm facing is the pmdomain act as a provider and the other devi=
ces,
like GPU, Display as consumer. While your case here is parent/child relatio=
nship,
the pmdomain act as a consumer..

> The issue happens when the pm domain device is an MFD child registered wi=
th=20
> mfd_add_devices() and the #power-domain-cells rolled into the MFD parent'=
s DTS=20
> node. In this case from the DTS's point of view the provider is the MFD=
=20
> parent, whereas the runtime provider is the MFD child.
>=20
Your case here is very similar to Troy's comment which raised in this same =
thread
imx-pgc power domain device is a child of imx-gpc controller platform devic=
e.

> Linking the consumer to the MFD child that actually provides the pmdomain=
=20
> makes sure that the consumer gets unbound when the MFD child gets unbound.
>=20
I think both case should maintain its own device link separately.

Stefan, can you confirm that the patch I submitted here will _NOT_=20
solve your problem, I think it's two different issues.

> Why not make the pmdomain child a DTS node? writing-bindings.rst explicit=
ly=20
> discourages it:
>=20
> > - DON'T create nodes just for the sake of instantiating drivers. Multi-
> > function devices only need child nodes when the child nodes have their =
own
> > DT resources. A single node can be multiple providers (e.g. clocks and
> > resets).
>=20
> In my case Krzysztof Kozlowski reiterated that in [1].
>=20
> The clk subsystem takes extra care to handle provider registration from a=
 MFD=20
> child - see dev_or_parent_of_node().
>=20
> I don't deeply care about being able to unbind my pmdomain driver and/or =
build=20
> it as module and unload it. I implemented it because Brian Masney asked m=
e to=20
> build the clk drivers this way[2]. On my hardware the pmdomain is easy to=
 shut=20
> down without crashing/powering off the board, so I might as well. And to =
me=20
> being able to unwind a device registration is a good check that the devic=
e=20
> registration itself is built the right way.
>=20
> Cheers,
> Stefan
>=20
> 0: https://lore.kernel.org/linux-arm-kernel/20261120-zx29usb-v1-3-b043325=
8e51b@gmail.com/
> 1: https://lore.kernel.org/linux-arm-kernel/20260717-uncovered-feathered-=
groundhog-eab16e@quoll/
> 2: https://lore.kernel.org/linux-arm-kernel/anPD-I9GDyOZSDO7@redhat.com/



--=20
Yixun Lan (dlan)
