Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.248.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008382;
	b=EQLT0VMv369UUoXqUgJhoWCN37/W8I2V9CyTYehC0Hg+rfZFTyex7hZoGlgW96pzLYCU
	 5OhuLMnNlIW1n5yAw29/xtwWERI19mX2zIDMdpoJwF3vm/sIKJ5urqzriEanNPaDSD9KM
	 36xYxoTrwK+zkWQMcmXXjUMspGGlTtWJ6eXSFmqTva3P9oYj4yFhJhTDVLmjP3Yi1ATtx
	 RY2A1ATQJ7Lu/TAE0kqpzoILot3Jt5arLxWfTof6CajWxoOJAgJ+LLmVS3a2D4r2UmjUZ
	 JD/5x1k+8BsvBPNdhKznLLBubvIy9/G9NQUCYAS5hY7VaLqIoxaW87a3wk2pzsSLKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008382;
	h=DMARC-Filter:Received:Received:Received:Received:X-OVh-ClientIp:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:
	 X-MS-Exchange-MessageSentRepresentingType:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-Exchange-Organization-SCL:X-MS-TNEF-Correlator:
	 X-MS-Exchange-Organization-RecordReviewCfmType:msip_labels:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:x-ovh-tracer-id:
	 X-VR-SPAMSTATE:X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=rBE+mWXYUc9DOro4irwn/MDJCSOnPeV8Ok5cd8K1fnQ=;
	b=Zf0ixADsSniP0qD3Xn4Q86aNoX/zlHq6q8OZ4FXtaJi9APA70s0GtyKcQPoTIBL4kjkm
	 GFyGyXYxvzrHfHMbLIYRN7iTJ+kxUUAgzG0NJLR0n5KvAIX1Ieed0h+DfgkdOchcYi8Yq
	 snnC6/j4q2OOlpx77Aq45SQP6n7NMrzKNZpThXcvuAxkjW/hW/PYQFy6Di8QccBHz4Hy0
	 4s3BXymzGoVSytLqTJ5PdCOj2BuEVwN4o/4EejhLcah57viDtgqrwT9DEwUDxtlAoqD7w
	 Uzw1tn/MN5+j1E0Ojl1kTyE6WmdnSgvjfOmQba2VDkmVr6tGRr62fLvQTIEuh/TroSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rapaille.org;
	spf=pass smtp.mailfrom=rapaille.org;
	dkim=pass header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=YffeDAqZ;
	arc=none smtp.remote-ip=178.33.248.79
Received: from 12.mo533.mail-out.ovh.net (12.mo533.mail-out.ovh.net [178.33.248.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7385606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 06:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7385606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rapaille.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rapaille.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rapaille.org header.i=@rapaille.org header.a=rsa-sha256 header.s=ovhmo349621-selector1 header.b=YffeDAqZ
Received: from director2.derp.mail-out.ovh.net (director2.derp.mail-out.ovh.net [79.137.60.36])
	by mo533.mail-out.ovh.net (Postfix) with ESMTPS id 4jvMw51Y88z60KN;
	Wed, 23 Dec 2026 06:46:13 +0000 (UTC)
Received: from director2.derp.mail-out.ovh.net (director2.derp.mail-out.ovh.net. [127.0.0.1])
        by director2.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
        for <mani@kernel.org>; Wed, 23 Dec 2026 06:46:13 +0000 (UTC)
Received: from mta11.priv.ovhmail-u5.ea.mail.ovh.net (unknown [10.110.37.33])
	by director2.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jvMw50rSGz2HLH;
	Wed, 23 Dec 2026 06:46:13 +0000 (UTC)
Received: from rapaille.org (unknown [10.1.6.5])
	(Authenticated sender: alexandre@rapaille.org)
	by mta11.priv.ovhmail-u5.ea.mail.ovh.net (Postfix) with ESMTPSA id A76812643317;
	Wed, 23 Dec 2026 06:46:12 +0000 (UTC)
Authentication-Results:garm.ovh; auth=pass (GARM-111S00596dd0dda-f953-4690-b0b9-3b2589eaa806,
                    82BB309BF8BC57A3F30C8689C060817D1C15B998) smtp.auth=alexandre@rapaille.org
X-OVh-ClientIp:40.104.30.141
From: "alexandre@rapaille.org" <alexandre@rapaille.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, "Rafael J. Wysocki"
	<rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, Manivannan
 Sadhasivam <mani@kernel.org>
CC: "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>, Dmitry Baryshkov
	<dmitry.baryshkov@oss.qualcomm.com>
Subject: RE: [PATCH] cpufreq: qcom-hw: Fix reported frequency when not
 throttled
Thread-Topic: [PATCH] cpufreq: qcom-hw: Fix reported frequency when not
 throttled
Thread-Index: ATcwdmh1YLHQNmY0b9VDJiOR3Iec8zNiODRjyylTmWk=
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Wed, 23 Dec 2026 06:46:11 +0000
Message-ID:
	<LO0P123MB7954D38502861CD7A6F46553FA27A@LO0P123MB7954.GBRP123.PROD.OUTLOOK.COM>
References: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
 <7d740b6c-702e-4bac-ab8c-d18cb8b56bb3@oss.qualcomm.com>
In-Reply-To: <7d740b6c-702e-4bac-ab8c-d18cb8b56bb3@oss.qualcomm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator:
X-MS-Exchange-Organization-RecordReviewCfmType: 0
msip_labels:
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
x-ovh-tracer-id: 7941253518878245228
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEIHaj3rjAED3SpODokA1MSYz3oKp7xLn75Szkbz8zONiwqOqqNphUG16iX4gCNlEZSe3Q1Ono7nMHT148kAtWr5V7xW8Svj5+OR1ov+JdCFJms8VaH9nfXwqvz6FeZoAKh0rqry4y4FrpHtI3A99D6pTsCQilCTLmY8+GwvsddjWUGYYyq/pvjjYOTelWScufDTYHzFe7Kt/AulKxPz1lOl6TgOr9dDNUJlXSDczyw8eXAFe+LJNrzH94fn4eKB6gSxsIJFJK+kxZbwNly6CcE0G5bs0mWqcO3qc1GI5cf3c7CVGIWhlZAvop4mzC45l+FhioZml3gG8Eg6MAyr6QQQHg5g0hn1RYnKQabSA/7N/5U5d16+NxAKr3dtUdTEb3jAgONvYpMnLYvStGw+9eqHde6A4fJ6tXvh/tVslc+CvMplJkNnZfAr/Ns6ufxANTgBzX+vLk+KXCwYF02317ngl/YfSTj681w9g5jiPAzDFSfpQmFoBQA+Nt7XfxjXSmOcqo7P0pnzvTjNKA9a/sH4fRpls1rWYfPl9CYmO827g1I61GVF/PJRohVDVrk0KnurMTOpx+PgNhcFJO+Xna3jXaXn2uSH0UNidw/HydoWPx7L7g+FEUsO5h3c06eTy7HDSHkYadY6CxXqkkSjQqPqWcS8TNzY0asjde6DaalNw
DKIM-Signature: a=rsa-sha256; bh=rBE+mWXYUc9DOro4irwn/MDJCSOnPeV8Ok5cd8K1fnQ=;
 c=relaxed/relaxed; d=rapaille.org; h=From; s=ovhmo349621-selector1;
 t=1798008373; v=1;
 b=YffeDAqZHlQYic2/jq4GYGLnRBQGpY9hrskfBrfwLSi5eT4m/NGVJPlhGR1ixuk9TpByvvcW
 Fv2d19OniTBZ9Yb+CpJCwjrF6a2OH3fDh+/lrUnVsvCKP98y/RsCvYCqD7hF5oQeMHH3mnePbGg
 QmDR2VUmQ4/1uNy0gb2wZqTvuwGqVbiN/5UAlcMU2DDnt3k9DlqXRI0Y3EtrJsvH6opceCI6wsO
 E43lmKEOjIXxYvcUPE4MOgK8pzOW60yC4binCcXByVrbqTPWC0PcjZXiLDlLqig9QE9qjiU/Gb/
 nyvzBi7pW3cLIw7DsBeLTkOH8fsl38JtHPyn8WuX+HOJA==

Hi Zhongqiu,=0A=
=0A=
Thanks for the review.=0A=
=0A=
On 12/23/2026 5:15 AM, Zhongqiu Han wrote:=0A=
> Could you please check whether your patch conflicts with the following=0A=
> tree?=0A=
=0A=
It applies for me on cpufreq/arm/linux-next at 79ae9560bd25. I get the=0A=
same error on top of Dmitry's series, posted after my patch:=0A=
=0A=
https://lore.kernel.org/r/20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@=
oss.qualcomm.com=0A=
=0A=
Patch 2 there fixes the same bug by reading the applied frequency from=0A=
the hardware. That is better than my min(), so please drop my patch.=0A=
=0A=
> would min_not_zero() be worth using here, or is a valid index always=0A=
> guaranteed at handoff?=0A=
=0A=
I can't guarantee it, so min_not_zero() would have been needed. Dmitry's=0A=
patch doesn't use freq_table on this path.=0A=
=0A=
> Is the data->policy move to avoid a NULL freq_table dereference from a=0A=
> concurrent clk_get_rate() during ->init()?=0A=
=0A=
Yes, the changelog should have said so.=0A=
=0A=
> Sashiko reported a memory ordering issue. Could you please check whether=
=0A=
> this patch increases the risk of hitting it?=0A=
=0A=
It does: my patch makes the CPU clock read freq_table on OSM with an LMh=0A=
interrupt, which it did not do before.=0A=
=0A=
I will test Dmitry's cpufreq patches on the Arduino UNO Q (QCM2290) and=0A=
report in that thread.=0A=
=0A=
Thanks,=0A=
Alexandre=
