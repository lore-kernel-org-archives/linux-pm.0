Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144925;
	b=cWo5idwrvVf8UNh63pGcP3Gf3irKp3ZDn5jkutGJwcoCMQSPmomM2zTFG2VjUjQYn+Wt
	 p535bH+ky+TD+FGNMkTCU1nz/2f9W1yW2m/rldOQsn0ONMdedfy7T9/yp1HUfj7FWBJ3v
	 XJ4Zom/peISjd/WtwnjzKeTq+SKAtQafjxbfIVPwX/aJ0wJPfwJEfTbPJGrWzbpB82S5X
	 ToPgU0Pr097Hherx/zcJlY9BOXL8kzspQlTZAp/FsmVd0vnMdBusTFMPJiehZjcCo6BLN
	 91NorxIon2vhxNsEpjA5slniXj6RjTFqIsnYx7CjDvOovcjefvKeH/878ci6R124nAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
	b=D1OYkA9CVVNpFtEzBiN9ekDnhfRyjVWSh8epLZkwljwdPwP0aHydGEV/M64HEi5g9lfk
	 b4hl8DuzOQqNlEpd/N+IhW7TwQaFDC6bARGSz326bE1Op3EMVvp6uMX8FEMS5gu3Y3x6q
	 xWSdrmEiU64ZX6/BDVcyQgQto/pWXrM2jTw0ZM/+H67Rl6vsWHR31vMuuvWc/Ms+HSLXZ
	 EKC16RlIGoTOCJKQV6NXWdyebYrViblmpcdkaBSBziIVRDpXL/avqIhEmRXsIaz/ert0W
	 Q1/xtRqme1lf1lArKQFXxKC8zaiACJuvOul+5BDSJ3SWxu9cPfalbIL3m02v8RgooFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSJfsrIz;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6D1606A681
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 17:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6D1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSJfsrIz
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1957772a91.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 09:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144922; x=1796749722; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=nSJfsrIzL0dUqJqEqHABq0yuAdAjEY78JftPtjDQB6qrEQwJ9r9+bSgPJNYwRX7k/u
         GSGQJo7DzW8zocFyxqz5953SqrbuzEC8MglC/1ekMe0z7uMxSmFqn3k8y7pojFjcaM7p
         ogyAVpxZUyio/3IGLbY6JX/YsxEjk35HTZpBvMvvHBb0K9N8E9EKjYlVCbTeB5R2cV8v
         ZEzAynldxA59p4pYz2WnpwE+dj5Cuu4rSOMCJDZZ+mg/N5JVb9rh+0c6kHcS1OKZzxoT
         aWfFls7tcUkO9nljwCmk0V2JaP0y4JLI1bn8cPDHZzaa6RGF18eih/XR3YCLwdYiOsYV
         EKeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144922; x=1796749722;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=km8URTfZrqvnNysgOvooHvNgkWIJTN963iQ0Qmpxm1MJ66vMfu5Y9RH3vZAtwAz0dS
         1J5gO7ICQjKk7DZEsLH3q96RQD2fDFc8D8TLK6wfIBi/WxMmBq7IZ2KzuNW70bgUJK3K
         VISiS5CC88vjoEluMPXkHJn9WWY6tyvtX+WSG11SxFchdoiwmHBLHnkbVVk6YAhIhC1+
         b3ad3D8MyF8vz/SBdKeoQ+npxpT6jgMoNN+EhY0kG+uBUFkBUML1zPDQklK015rccN9M
         R5Gar06RZt6O6d9evw30vLIOM7wHmTz4aVfmaFBMlzwllJI1TYo0nx0maKRfpbh5/Mtw
         Crfw==
X-Forwarded-Encrypted: i=1; AL+hErFaZGrYmCYjqsVl8xYME1Ep9uEa6bc+RX9uc4vQbLXCAuRpokt/ZerzQjwTJvcbaTDeK7L5k+1NvA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/MoLP0PBAiRXFrnex+Xxl+Xt61nCt3z31RPu3Nfvq+tMoHsCK
	sDlagnEiRBsgVlboScTWpByIVOu/xW2mcps+G/lDqBx/bGMquhAbkVs=
X-Gm-Gg: AZFdTZdAziB9LivVSb63HfEdDNnVKZkOv9ZVjwUH6BZ3RcpfLdZS2XN8uiew3Fdp7vR
	lvswBpoh30cKB7CmNozHN5TvT8WlSY4J9f34dwhIfzg96X5rkeWrZtVb4DED/lqbt+e8VtpPe7l
	p05O+EIE3zi9SKROHp9rFWX4/+kvSr4jJpBNjqsxBx0AqDsJdj/07nGdk8YM16HaDbbtbckWAFS
	5zTnhoLxGPQ+wF5xtgt+W7C/W3VeD+tKNi/tweNDhrszi2DMz1b2iMzYSnX/ord2jbMCRx2LcEH
	OhaBCZG8YtEOI/UWpQ3gt0Seg1XTL8ohy6nVQOf+RitKjM6mz5BTXLW63b0jKdU8omWTkoiTAle
	n1TuLDyQ5vi2vYGRZpmITBPZMZSw+rUDl0fmUd4ek6tKBGSirx8qMPh8sapVYz6J9cy7uCGbJc1
	0Vq8wrcpYJEUxb7qOtq7H0+xz7jw7Xe0fFUtGY0nwgRpNZTOaPjMBMlj+uo3FkUFRuRDUgwtMpS
	OF/61avht1AsZWh3S11O1jjIDyrBWDZgXi39EtY5Vkb84V5uJaDvakIfQbKNVs6TIbh8593nzoD
	B+7nWukZQV9LxIXgEZfyuLdPogvVpBTHioDCb7Du696oEhdXEduwQpEMzdPI
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b5728d2f81mr7177799a91.40.1796144921868;
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm18619969a12.29.2026.12.01.09.08.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] interconnect: imx: Hold a device reference for main NoC
 QoS
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <aw71FFXhTWEVqUm0@SMW015318>
Date: Wed, 2 Dec 2026 01:08:27 +0800
Cc: Georgi Djakov <djakov@kernel.org>,
 Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 linux-pm@vger.kernel.org,
 imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <AD91653C-3173-422A-A77B-6A9A0D4FEBE1@gmail.com>
References: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
 <aw71FFXhTWEVqUm0@SMW015318>
To: Frank Li <Frank.li@oss.nxp.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Will send v2, thanks for pointing this out.

Yige

> On Dec 2, 2026, at 12:25=E2=80=AFAM, Frank Li <Frank.li@oss.nxp.com> =
wrote:
>=20
> On Tue, Dec 01, 2026 at 07:22:42PM +0800, Yige Jiang wrote:
>> [You don't often get email from yigejiang86@gmail.com. Learn why this =
is important at https://aka.ms/LearnAboutSenderIdentification ]
>>=20
>> imx_icc_node_destroy() drops the device reference held in qos_dev. =
For
>> nodes found by of_find_device_by_node(), the lookup supplies that
>> reference. For the main NoC node, imx_icc_node_init_qos() stores the
>> provider device without taking a reference. Removing the provider =
then
>> drops a reference belonging to another owner.
>>=20
>> Take a reference to the provider device when assigning it to qos_dev =
so
>> that both paths own the reference released at teardown.
>=20
> Move this after ---, needn't log into commit message.
>=20
> Frank
>=20
>>=20
>> Tool use: Codex helped prepare the commit message and check the diff
>> against the interconnect tree.
>>=20
>> Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> drivers/interconnect/imx/imx.c | 2 +-
>> 1 file changed, 1 insertion(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/interconnect/imx/imx.c =
b/drivers/interconnect/imx/imx.c
>> index 9511f80cf041..f930a947a622 100644
>> --- a/drivers/interconnect/imx/imx.c
>> +++ b/drivers/interconnect/imx/imx.c
>> @@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct =
icc_provider *provider,
>>        struct platform_device *pdev;
>>=20
>>        if (adj->main_noc) {
>> -               node_data->qos_dev =3D dev;
>> +               node_data->qos_dev =3D get_device(dev);
>>                dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
>>                        node->name, node->id);
>>        } else {
>>=20

