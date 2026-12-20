Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783658;
	b=InrjplpRSEWT4RRHvpHWyzzrIGJcF7MoKfHaJHl/kex1V2fX+/Xj6RqEPgK823d+xnJX
	 SNeWZ61eCvUjp5JRZZ7KgBReG9bywBOa3ohMM+lR8TawrDtuxZ2C3bA4vPyC0SSRVZA97
	 7Y43n8RwTZOGsYDDS6PkO1x3qtTPXCpL2LLsLy0kI9TZmCEQbm39Q9YKxcGcTJHBEI7FG
	 ag3H7aVJYEjfeLv8oiDNhGADZxPnNyAG05xBfv5ltktlkA4P0GKiaVBwHej6TQ62GWcIt
	 Mehnvw98S5BBlyhQIU6ZQuFvIbulZvu3k0FvX5PtcjxUrR/3k8NNcyTH8ABI9+diBWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
	b=LrS4ETwamftgBqerhcOkm/3DjcUZLPU48IhbZtCgjTGdZCZ3ZKpRGYYSFgGHsoTYEG1E
	 BlgmcTNKRED/S9wpRJenw/unqhv/w5UZQtFQcEB9I0dIPUfi6VfCZlLQRXDDZMpLJFLLy
	 sBjrUcgy6Sb+BnHyZkibNbbba9XYseINfnLKuy8zLVY3IQxP+tQztVZj9tDz1vGXzsfq7
	 FfK1QMsypFS+G1yjPkmVnT3NBsb3c32cKjXzM7fm/OSiRgoHTzi+d7Ri3MmYNhK1aMuTX
	 OADDywxXZtMWvmBLID96nL23l9S0f0L5DwIyWoUA6nNb7mxRJTrSfxCeWUEejE6BUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6506D606A332
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 16:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6506D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6GiQ8Uv
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec1cdf7f9cso367196f8f.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 08:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783656; x=1798388456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=S6GiQ8UvFSjUnQ5Mcxnu3YUe0/oYgVh5D3jDdmYaGhr8T9TKP4iZqMa0+ACjkOzaqz
         2gfeOJc+8r1T7JaRIgwT/QogIP3Sae8PTYJ7gRL3fBnOjpiybK4PxrFd2o4aQG1lo2oD
         jDAZy7ChR1WwY+ABhN5WnHZ90SjAKeTCj3c3q/MTBKHKRw/YMTZGfeQDqTHJUO04dudg
         ebHFqgVHB3xuunQZm1sBBY9MZeuvWgC7zFA/G29rS3yVcKH1XCrDxPbCsZ0pNjZLwR1g
         15Md3WmCFZ2RKPqzEPHAeWcWA3Mi2/yAn9q5vEsU5WwHjuZy4oJQf7JSH0yZftzooPJT
         cWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783656; x=1798388456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cO5Lge5GLUh2nkcmOylCM04dm/HqrSs3WBXfJbc2kls=;
        b=wCeJ63WtzSk1lZFGNuNJ/IjoHwRFHZDG5/rTtSCxM7lJKvb6wrX2pmMifPS0PBKsmk
         SVVFj8YAucw8cZdWyYPvp+vsKnQaTeT22c67QSi1BUT2XpAGiWPyTAkJtKL0NwGSXB8q
         2TLyki2rmzb/U41jcneeDpHstY06V1yCJZ2GAh06Uxuu0z6qLtbkEC4hsWmHS2oJYhI3
         FANmFLr1XBhTtfAr/Id0ZD4XhNGDuegZHxSCKpxB+Yd/u+y/ALAGwMxGwofePLuOT8qy
         ujYCkSH6wphSABnEhBB49nyOZ5Pq7N5DlOpphTARxtZ8PrbkueQpMMmNY+vi3afGpL+j
         YgEw==
X-Forwarded-Encrypted: i=1; AL+hErGhK+n/2CcPOF3pLdqwmNz+a0gsQvC4SRpzXZLmj3D8thiP+C/uJQZI2GNELaT4O+AdeaeIM5lSOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2n8m2yfp2KTrqM2h8jkFDb9Vp6ONWCrJDRiJu8kE5yfh9mKOC
	5XorPOITXQLmbtRyBzHundpjNYa0igKWDK/rMQhBAou10vCFA6LvR1YR
X-Gm-Gg: AZFdTZeV8HHm/iD9ic9V1OfnHnS6O9i6weT2lXqzQXoBtXKv8mIRd1Q4HeXKaJXZEpt
	p7ACiRVXbdG9+M/Fp/+47HRuSBRCLE6E1Y0/0nIz7aJNTtrKhvV8CitjaYLXnxQ9ZqLDVo2jrZW
	uWL+fuOU8/UFlL7jOMzldDpKlAitTOPv+NuaCXDNNKTvYMJgmfNSNoPpy4i/+BUeDzKvHkrrV03
	SJ9MT8JlvFX9loNTvfP5o2dZPz0Cndg9U5xjP8nGdw80QI+vBC8HogessWWDY0RxW/8wK7yv9zB
	qmy//FJ8gD52ewfDe7cHjFxk0/zLr4YpkFuSvp9+/IvYbrfOlbsrMJ+oa53N2HVppK3OJM29Hpd
	xS0+NgLMD6tFa7f+9UglIw+9SuVoJinJfJZXhWQb+EqrAs5M8M8GhL/dyDCXVRKzhGCD5q/kTJq
	k2Cg2Mqmuak/zBiq/A93dk7dJZkuDdmkgkthhA69S4vZtES2AXeAiy1UU9qgDHY4PYeuGdoh5UV
	tkEl5ieVWlG8qdstzu1EOdWMLpoDi4ARmdwD0v2DOhz94fG8fRpFgIjo3Gl3WOoGEbctTaWcdoq
	97GgNz0epzjwJ/qdE6OHekegQDxhVp2Tmr1lxZi5z8NvsbCwoo3L5RMlX4LXpq8pk1NF30DMlAT
	zpRU7Z90U3xiRs42Sr+tAOiJeCV92eYx5k7g=
X-Received: by 2002:a05:600c:a01:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdb24829ffmr79206115e9.0.1797783656579;
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm129622775e9.3.2026.12.20.08.20.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:20:56 -0800 (PST)
Message-ID: <cfc6a50b-a906-4681-a1ff-cc019b08c7ff@gmail.com>
Date: Sun, 20 Dec 2026 18:20:54 +0200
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
Subject: Re: [PATCH v2 0/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): all providers probe, and UFS,
USB, the BWMONs and the remoteprocs place their votes (visible in
interconnect_summary). The phone boots from UFS and suspends and resumes.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
