Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647711;
	b=EahzOSss8X9sHB6Q+I93sG8dAQvPF66NWx1qpgnTWDeCjv4HL76RsfK8JlnQFUWLanga
	 3sT3X8agrdQYHCVxI4Dmljz0b+C/KRk+2HhfTskllbcBJ447v66I9oinbj9kPgUUG+Y6Z
	 EW3XwuwiEAi4saQoEZFFqzxbShgvnpbsBw3pXr5v81d6YDKZNh9p0+RoJtufSLbt9iTzN
	 8KMubPpuXVhDZZoVBU4uJskzTyjvXQPQAQ2egjMcf6C8y+eryh9CYi4unPH7np1JNT0Dx
	 vXhr9f0ClR3MTCtSco2KVVa/N5Vd6q7D7JdxvUb7i7mdUeyucFx2EGfwrZRXmg1XU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7080inmHBBDQqKExeQ+STT/OvtMFes2Gj73tv16HATE=;
	b=JZFoAjV4xft7Jb9svlr4u0tLFt+fZ/Q9s8vx8bhs1RSgkmR4yHBG1fWAjtzu3jFGk4nB
	 hWqnyvzH5q1fC913o4UWLf994IDFjYve1+TVtamyVsuNF/9WszczqrbuBk6/CqvvAB4Fi
	 YH1nGyOkWLB3esq2lgjxgNkKYcCGsfBppU2T4ruYmkb3KmDRM7AllniaSlU3VEZXrQzVN
	 H4nUCuM03KvKYy+3Wd+OOcJBkmNuSmICIW1G4acivjxuESJ5i2ePamFghIFZ2TSWJBOCP
	 QAt3v5qzkZLzd9U2hmt1WxHXV6pzPsBGecPANpyL7lydoNdsMtMtQPKOD23gAH1DLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zriqHhen;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A63606A33C
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 12:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A63606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zriqHhen
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so3535241fa.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647709; x=1797252509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7080inmHBBDQqKExeQ+STT/OvtMFes2Gj73tv16HATE=;
        b=zriqHhen0XlxnlzC3HNitiWT/OgIjE/8h16Qg1/hqImOHwi83s6WDMbNI+vsvZ4jGb
         HJIVbcWjfiHdAkEjKKOxw4Gnh4QEmvqM4/fx50TGN2MeRAkED/KbncmfpZF9IsdpcPdL
         D31nZJ077odgLm7EkgLbS78zw18jf3kDIGSQpmQWwt7qYWtLCp9cyaLP+tHc0zVP1Pi+
         dYL7UzlyFkqprbLNy3HmDiA86/2xK4Q+AgHCi0JpWBOtdqu7B7pBokY9TVWOwHugQsJb
         POWvFygcpZgvY2shyuml7j0RqfILD3ouXOj0DPAkJFPScAKHRcz0uhIFRgnSsUodij6P
         UXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647709; x=1797252509;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7080inmHBBDQqKExeQ+STT/OvtMFes2Gj73tv16HATE=;
        b=f338jr1oGfggiYsf0A3xj/TxvyrRlP6QRWooRcYlZdya9BXFCMuyoc5oP3Xu0fdY2e
         IajZlImardGmf7brC6L9xnhpm7ryEU/5ldCrmPgiyrWNvko9Vc7fb+5oY6MRlnyPrAc0
         JdFnkiW9cSolr9FDI+t/lgI5OOEyCy8GXVl0pkS9iVFPXEQPdYPZucRRa+mHtPM1tpay
         zMCeBsWKrqaD0LCj4uQT8coVbWFBmPe9/KfXcdS44vJxScARCZ7lUsH6jecJlqW3Q9Wz
         jUg5T76rYIYqk1dbIto4aMLtVdKAPKVNLRaDx4YPWhOEoQC6j+ZTnCx/utFpTOqKJ1y8
         EB3g==
X-Forwarded-Encrypted: i=1; AL+hErHlrsqp4CY2oQAs/VS5UMDIBHKBIksqeOFdDZOUXbgG3ooIy6DhLtuCSppBA5KyfuOspXlzHDUHzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVOStf8jGpPC6U0sqGtgH45EeE57cnvzPk0tytqyK4YWCq1isd
	QbIZzWxQOa5FjZ5KeweHai9HEFORLReUsKNpef9hD1zRYLezu2MhyFE0
X-Gm-Gg: AZFdTZd1UtdJPanTRmD81BTFaQAct+sEM/IM1vyGus92L+VRigl35qxyROBAjq3S4eg
	gkzHf+DGTSoU8O2vCpRdd8MEWr+D4ZhiYRVTgJG+WAL3cme/tuHyiIwfZaxW2QJAZHUsI1f9k7c
	0er4an/bbVLkH1LQgXrmqPa2Hy+yW4WS4waNjH9wRHw/3vq3BXNq/UtYSwyl2nSF/SR2EqiJLB/
	7DJ+YIwx3KJyzEVyGpTOhdxc1taey5xZKl0dQJB7JAwvjp3RGNVUr5sbyYipsCWnjZYY/weIEgR
	S+CkGfCojemMLoEewzu2yON37W2536FQvQkcO45BJV+LtJ80HcuSssUqqinX/TRGuwRdLphb8Dc
	OBsJkuhI65vmYWjYfJNq0f3fMinycc0Q2P5u3K30VYXFOl9ueKnjWJtdT8ooTSvxwXOfGFIsnT2
	4Alu1EBpz84+/aM6VC2CbAH1As+HtNX+DMuPQUAt2sDTScYf6hrWJl7xHFcMR2xO6G0ZiL8c2QP
	9EQZ/ms5BLX39wo0CjyikngvKJbyiT7T+BkLiF+xde7fp94Y74DKIlHwC2xUdFM1YPZFVlK/PYN
	65jbttY9uEXZ7G28dP5LYj8Z9hQOtEtE4iDLIFrjAc6ZnIEWSJkvDaUr5DYdZwbUWPgYGFGETch
	9XlZb5MDm
X-Received: by 2002:a05:651c:31c8:b0:3b0:2810:8c45 with SMTP id 38308e7fff4ca-3b028108fbdmr6489151fa.10.1796647709264;
        Mon, 07 Dec 2026 04:48:29 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b03024acf3sm3533731fa.34.2026.12.07.04.48.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:48:28 -0800 (PST)
Message-ID: <2df8f489-4749-4ceb-a60e-c50235cc1473@gmail.com>
Date: Mon, 7 Dec 2026 14:48:27 +0200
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
Subject: Re: [RFC PATCH] devm-helpers: Disable work instead of cancelling it
 on detach
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 02:54, Eric Yun Lin Chiang wrote:
> devm_work_autocancel() and devm_delayed_work_autocancel() cancel the
> work when the driver is detached, but nothing stops it from being
> queued again afterwards. devres releases in reverse order, so whatever
> was set up before the helper, an IRQ or a registered power supply, is
> still live at that point. If it queues the work in that window, the
> work runs after the driver's devm memory is freed. The comment at the
> top of this header describes the same window for work cancelled in
> remove(); the helpers leave it open when the source comes first.

The helpers were written to avoid problem which occurs when remove() 
cleans something, while devm clears something else. Problems resulting 
from this mixing-and-matching described in the top-of-file comment, is 
present regardless of the ordering of initializations.

Problems caused by wrong ordering of initialization(s) is another issue, 
but it often causes also a race at the initialization time, not only at 
the clean-up.

> Use disable_work_sync() and disable_delayed_work_sync() instead. They

I didn't know we had these :) Seems I learned something, so, thanks! :)

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
