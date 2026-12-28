Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466057;
	b=oVBC1X/0MTFi8tgq0L2L5eNAhiDXlaC4b3MqDXgKhENbbaMgRbNCWIqPfJEqmeUNGaun
	 2Kt0k7M8u5LK/T0sYiMC+8ZjtWLYBTZ+EpGQcBx3uX/4X+WzgdnlHTPELrbYdULReVFAi
	 hNgW5jF/Zu9QQoPYUtgpvREzCGt1/a9vyirs8gnrjzopo4fWjiISqSvI6GeHE704ZS1Uq
	 aWL19Y18/L5fJCffCPj6cmQNVKr6KV0tUotJDsKMClwLmGccQvGjEEH9Qld6C33tldt7e
	 pT89C6/isA/U5PsGgHrGfUO/iiSRnKej6Jf7kBfagYIyPbPHwBtxxenQqtDoAK0rEiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
	b=pyc5API2iUpIG9QWUj1dFzEzgVhRKabGDvmVp38vd9cuwkPh0smqSPHRQSrrb78se8Jx
	 R3zObnftJP4LAmHlW6/KpvhZm5CnhvfUMBUNUWG+ck+781b7EHT0G4WXiBut4lE2irhNP
	 zGIWlGZrJiatk8Ly31rG2AphzLytAiffQD5X6N6TJzGLfAPtCWQ3/4d3wGNPNSD0SuQmU
	 f6oiZ0sWUeT2k85xT3PXjwPuHBJ0O9VW7INlVSUINLaE6Ryxqx+0OY7VWqRJiLOdBoa/N
	 XeV8xqnbC8eJHNq/muxpEgJPr1GS9f8MzmZplLE+gEwYmNMpx4VJdCzr4zi44W62oug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16181606A69C
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16181606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2921809f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798466055; x=1799070855; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=T4qWPf2F7qoJkZnBgtkq8dYQj4izvZT9cYBpOfFNYIRNVq3ERUx/c31uSWRXASYiw9
         6vtT7ZQB93DkMDjj//duHZZg81r2E34PsUjgVfOi0VjuJlkIv4D0xVQhb5ulaeVCeQtC
         T/tYAsP3tsKTdNBlAga0pL9rvFH1m03WX4q+lOLYb6ujMn6lSi0UFVDMxexjGca0G86Q
         F4zVdyyVDD6grp/9/enpcG7wmr4d8eXqcf+pC0/1P7biH8Us7YjoJoO9E1y6nem0BGV2
         T9sd+2/0jIYmNPHqajEVqEuTnky4w5sZ4aEZdjXrYLsfbznVLCbSVBIiWePzwNuGRml5
         Cbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466055; x=1799070855;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=ppuXqCEDFG4nsMEqVXpxHZC5LwZAgRofDVN+/BJEjfBiAFkcv4wvMOv2AH8Cq1pzGj
         B/1+pBWH4aKemu3ywyxMkIYmKQ12CZp7TXlzZsK6eiVTqlT7FTbsxXI5V8G8bcTAGm4D
         czMsYCb+q9kmgQ9aue+uCAUsuHsTJTrSgIo3rNTuR5/XX42ddFyBOBSJ+oGSEHuF53xD
         Fus8N2SUA5wcM0FO/Te8KlqIQ4nrPTQERiCFoglTm5RS/CyXOWXO48RgPvPxShydMSb3
         t6pvszVCHCaR1IIC7oUDXVIBMg6pdIjZqYC2Rcle0UJCBRcxRhOsAfNIlYVZUDkNpWvk
         4rqg==
X-Forwarded-Encrypted: i=1; AL+hErH3UhhmCiuSaiPaUDHXaRrzeuQh5boT5dFUwfbsCWMyh/BA9EYQ7FVtgfb9K4P4x4QqLZRNXghsBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFokv94oETzVh393gETFM+Y0c43QCzLPvGyDTkfnnrRvdY5QdRT
	JpIJp9dcoZpamqTqauwCGoNgwUiDr8T2rCyiUW7y4F27flzT92idSytHRxG8N+Jcn2I=
X-Gm-Gg: AZFdTZcDZcB0l8He/SPwlg1OhZD0KOq0uaWSbOYCDaddTkfxHbNVniw/mG3Zii+pzB+
	/wciXF7V55IR+T68O9GKdvWWq2ndymp+tPP6C4nVZdr8on8mcI5LFaZ+sH4I9eRwFFL5Xu20qaE
	IvsVdgZTsaSYbhJKK07EJsZUxKKdE2DmN4otyI6Q4zBv8HRh/gwzZuPFV+fOR/h4T+60ixd+8c0
	9FlqTUz7Mb8pQtu8caYGH4VBA/iGzCG0zmTYuhd5nA8aC/y1M3EQUNHlckc7OhRF8ob5OyJ0kme
	fuyl9HUDHozNIL+1kj7lci4X/9Xn73IVXEcmdOVEQg4ZaiIYNyuJ1L/HCXtAAzM4TS4icuzWfMc
	247OvfZIs/45BT7/AaozSEg6ucV8qdiE4Wdi9qo88XTz5h1ZqviRaJvO67GoBMIrvGa5XwmM7G6
	fDVmxs5F2W3pobLHHM4tSAjHJaQPeFpUZ8i8Mpz6WQCVTg7yG2nzzo234zMFb7Tht+ii6sxtSi2
	7IvBRqqjHVvO2U5Ja5z37G5J143RwnAjFXc1VyzovbQ5p1cJkd4I9r+t3PfoOIZVHS2fuNasSeY
	9x6qA+ZvS7hYnq97X9dqQFpenyvIR8vJB1+hZ0sw1inQNhYeMlSUeBc=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr30751330f8f.33.1798466055328;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm5295185f8f.22.2026.12.28.05.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:14 -0800 (PST)
Message-ID: <c01a73f9d3cc4600983ac14620982d3f0b541b7c.camel@linaro.org>
Subject: Re: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,  Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Marek Szyprowski	
 <m.szyprowski@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alexey Klimov
 <alexey.klimov@linaro.org>, 	linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	linux-pm@vger.kernel.org
Date: Mon, 28 Dec 2026 13:55:05 +0000
In-Reply-To: <20261228-radical-important-badger-830dc6@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
	 <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
	 <20261228-radical-important-badger-830dc6@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Krzysztof,

Thanks for your review!

On Mon, 2026-12-28 at 11:35 +0100, Krzysztof Kozlowski wrote:
> > @@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *=
domain, bool power_on)
> > =C2=A0=09pwr =3D power_on ? pd->local_pwr_cfg : 0;
> > =C2=A0=09err =3D regmap_write(pd->regmap, pd->configuration_reg, pwr);
> > =C2=A0=09if (err) {
> > -=09=09pr_err("Regmap write for power domain %s %sable failed: %d\n",
> > -=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 domain->name, power_on ? "e=
n" : "dis", err);
> > +=09=09dev_err(pd->dev,
> > +=09=09=09"Regmap write for power domain %s %sable failed: %d\n",
> > +=09=09=09domain->name, power_on ? "en" : "dis", err);
>=20
> Your patch #2 seems to change it, so that should be squashed there. I
> wonder why I did not suggest it earlier, maybe the patchset had
> different layout?

Patch 2 essentially just moved the existing pr_err message. I'll move
this patch here to earlier to avoid touching this line twice.

Cheers,
A.
