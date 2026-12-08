Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746656;
	b=FTMa8VKVWZ0sV0ORNGaBkLjo6YueUXFExw+v95guM7JMGqFnPqHeHBy53FxHyQioKytR
	 gW0B6MJcwU/kUvG9sTPeOsZN2ZDLxBA/jxEgIJwU8leZaUaoEyOtFe3pUrKNlLiU+iqIr
	 0FLlEhFvodh3f1M4q9jNUG5QCIXq9php6YWlGLe3IVGc/q+/tWeF5Lz15dLvysP6glkZK
	 W9LoQMAHnfgtSMOlq7NyyqcP4MiSNbVtK2fmog49UKg4TI20EusO+VoEgFh4x2X75b8Zo
	 O3fgarHdGN4MsYI1WpBo8KkISwaNZM1AneiIgLAvAbHf5J54oWCGbtRb7/2XYN9nivg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
	b=jfGLaCzYwQDEkbTiazZZJmjwzPgcOOzsMskgWjxZRz6lpdHdBcEvJKJedqEfi1uiaSD2
	 wKo+EnvAkTsIC6vDI+cjbKR0rGKF6KKEjbfln3FrVCvobzh9xI1c9xEzjXNNxXeoASHhu
	 6vCafxrWaqpZdFpvffmxvNSfr1D4axh9dDMlyq5n23xqQPIRbNiRzqwjTY0uA1yDnjP0b
	 UhAGWiugCNrjG3dDdi9ca6FiHr6vEhG4nR0UHLyTyFf2gw3HIJr5GSLBTZ/iynJQwWeVF
	 f70/NCQwqeawLmWPrEm/ReEnvT+62wFpYqCosq2Ydx8XTPfylV/jrYD2/fN33VqrzWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VUghejef;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C63606A330
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 16:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C63606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VUghejef
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so36759325e9.3
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 08:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796746655; x=1797351455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
        b=VUghejef25GYbULR2a0E8QwhCeFKmiF0ZFgHnKviy1gR7fSG4NZyjT+vI5iANOEOyR
         e1/L1SdPbYnO00B1JySvJ0r8YsskTGwwR8P7txS8vNlb8/yql2oTYdvMqwnu/c0Mzxvj
         haeYTqsB4KsPeGNOpB3hJjyQhkD35M5vbBUgAZfsSpXNumv7LLo7SwzZdESWu+nm3OwG
         qQLSDV8eN/2eg0jjpa1FqngIEJp7CIDJaeA4IO5CNr5ACwVDk0AtfbfKrA/qTOLrTqXK
         1lLgHW39YCh2XR6OQbExtTeGBlarLCqEtRCXKsC3H95tunk9x5gotUd1hTtbRuavg7N3
         +U0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746655; x=1797351455;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sK5zzkdKagvDiQg4CZPjiWskQLlCfcj1saUYU2q4UQ=;
        b=1LzaCrV7/a6VODWJq5an52jZPUoS0/5QYKKD3p6Zz51LjBumj3/hfoSScuF5L6gKjg
         Tht3rJvBi8UwhaeSjJlpnV9Sq2BABIJ15U0cZ5FEf774ddRufO6boopm483A67AcPFWp
         nzZ7pfX/ghlN5eTHjFa5W+zvEcrb2aGjnHK/5zF9pyYaVqjx8HC3cWtdeP263zqnaI7z
         zoBG+qZW6zd5qkFyWhrDW2kbIzmgRpEjo4MI1GcxgO0Vc6my0o+WMNvT2EnzP3VDz8Da
         Dqw4hd0VKOjVwFawm6IO8o2zBOdSvdyS7KzptN/OsrncPI4NVMR/Sw3jSMWeGgxC5Zm4
         HZhw==
X-Forwarded-Encrypted: i=1; AL+hErGjIw8mKa8+lFQWEerOGRqJlqG9wDz0XnJvOc/fsWpAJOXdbKbF1yEbnpNcFe8qPZD2nZ8n+erGXw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+rV4hfVj5btdaCtY2/bvJxLz5buYX+tgwxwCGmulqpdbJ3X51I
	i8ixBAu+gnwFJoZvzV5a3tfZ6zjfoKI31cNdi4zc2qFtAMpWf9rXPpmI+7LlVCQCy6o=
X-Gm-Gg: AZFdTZe8bxJTM9LIqDTRsijqjgeD0esQfyj51x+oNIccroRqvCWLws5nGbSzYsoiCW1
	/FHBCkiUeSQQjXoZr4U1H6tAFVhnReRKmxmxeAK+8fXFs9LM0KjWzMRkpm7luRMH1AYMAUAGZng
	YNLe+1bN3zm1enBPzF7iPPTMWn8zH+g0q77bjBt93/mBD6CeIAjaHnMR8gnCN5Seq6vkJEFl15e
	+eCWmb7m5UlsYvBeN1t4LkWW2BNLiOnPb/llsni9/1UWbuD3y1sIxhj5WMQFv+v1YoSawsq22uO
	i3QVnZIkQBHA7ewnxpYGGsJc3kehatNmCNEVPVIBQT2pUCVPHZul8Qn/GOwmTuyJ4NbEVeRqUMw
	5h1Ac1WnuqE3pfCkzzXd8dNxCycsi+eaZLhvw2Yyf0E6kb55L4iOS6+AQExynFh2Hyg5H9+Sat0
	9LA5Vi7DPkL+rd3H4DkPgZhgN6r6ZpHgDxsG6QEoicq2Kw+S3bv8daOH51nD4CKu7Xu+ErKQIr3
	jJuiV+VFGExWa9nTsfdqLK15Ey+EJ5G9huFdYLHylf1nuzrN9ReDSFLdORREZ0HhbriZXcAtyyH
	v7gWRRg/9v2DvMbUZd18bePNGagZiYK8O6ECAeAXsFxw6ChIViiuXi2Jiw==
X-Received: by 2002:a05:600c:840d:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bbeb8bc0f2mr345400195e9.7.1796746654622;
        Tue, 08 Dec 2026 08:17:34 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm74705215e9.1.2026.12.08.08.17.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:17:34 -0800 (PST)
Message-ID: <f89af442-982f-452b-ba09-ee7b1ed98a96@linaro.org>
Date: Tue, 8 Dec 2026 18:17:30 +0200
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
From: Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCHv3] thermal/drivers/samsung/acpm-tmu: Fix spurious CPU
 throttling
To: Christian Loehle <christian.loehle@arm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>
Cc: bzolnier@gmail.com, krzk@kernel.org, rafael@kernel.org,
 daniel.lezcano@kernel.org, lukasz.luba@arm.com,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-pm@vger.kernel.org, =?UTF-8?Q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>, Peter Griffin <peter.griffin@linaro.org>,
 Juan Yescas <jyescas@google.com>
References: <20261125173959.2198116-1-christian.loehle@arm.com>
 <CANgGJDp02H7-wLv6DoaPMeiy4UvDUC2nvSR=+mngEZ+Z4Hqgog@mail.gmail.com>
 <2162b02c-642a-446c-973e-ca80607da294@arm.com>
 <CANgGJDrnH7R9aTXhH-nj710OjwNcUTfpxE7eWGSP=9a3eoUnug@mail.gmail.com>
 <4adc1712-3608-4fd7-9eba-79b129c67b77@linaro.org>
 <d5dc9289-12fd-4827-8d94-59e97b338f41@arm.com>
Content-Language: en-US
In-Reply-To: <d5dc9289-12fd-4827-8d94-59e97b338f41@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 5:36 PM, Christian Loehle wrote:
> Do you want me to amend this? Or is fine as-is?

fine as is, thanks! I gave my R-b and T-b tags.
Daniel will consider it for next when he gets to it.

Cheers,
ta
