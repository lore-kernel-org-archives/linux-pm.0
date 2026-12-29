Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536526;
	b=HgO6CqhY7y5VhtY71RzJhz9791Z314JUkGJgoB1jkWAYQkEyIExw4jAL/DuGgiGdsB5r
	 dZM9KcW82qRuV5C41I8Zmv05FupjtOBW+og/uPKCWOWXRfT+tlBMmEIBmRzi7WL/wUrWi
	 Ih98o5OybgYCWzvo4Mc7ZRWt1omg8bI2XEoRc9zo7qZwn5aYnKwgE1qPyZivnl9ygUwE6
	 bjVyLpWH0iyVEPKrhpUSoEb03jN5ziaTh/u0LvVEOc7rpfe5ZqugjYua7DAMd8wkbEfw5
	 vcF2JS2YXBY8KTLnr5vxm+0VaX6SEN/31dMydB74wsLTI328DfSFO1gKKypUTBoQLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536526;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=HMJ7iH6V4XebjaiC+ESUZ3xRDHufk8xYVgseuVeAYoNjdz+6rtkVQbqc69czfaLBx5Qb
	 HOLrTGzmaNA2gmcerbl1CxLEbgiVbQ/T17uZWvS7IkMilaZApnkX31Zg3lT/Gcr77yCIs
	 x6R3xRuVTW5xpYmI7M8w1S0ro1hnoHf2u1/6XdDi3xC4AwOVvhkux5+kLRDLEfmSKSj30
	 Uh/4ulGYYEPbo9QChFbG2wfUsODSzJesj5eEm490mple5fOA52ZU6LeYDtYlN4XP7lUMS
	 tn+mtED4lEdX29IIeZZR9VcRBAfDcl/q2vfZK8K4JCxOl90DJpKN1qLCmiJAzX2G6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEePttTe;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QjU8XUuD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812E3606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 812E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEePttTe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QjU8XUuD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798536524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=JEePttTezK9F6P8CDzRfrJMTQ860E8da3eS7CWmhQYySiijW2q9YH6TqIttD9Kh7jRpHZa
	Z0om+CQJEohwlfcxutUqXVFmTeolkOCPTo6bo9nTfZQtZAK6MS3AU9p0S7oOPjqMGQ1eX1
	f/K+jgS+8zeEa0zV9x47HoND2V059gE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-569-tNtw-smRP4Gsp_GzXuNzSQ-1; Tue, 29 Dec 2026 09:28:36 +0000
X-MC-Unique: tNtw-smRP4Gsp_GzXuNzSQ-1
X-Mimecast-MFC-AGG-ID: tNtw-smRP4Gsp_GzXuNzSQ_1798536515
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f15400888eso2177675f8f.3
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 01:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798536515; x=1799141315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=QjU8XUuDfFV5oqY7Yr8CdJ+r00iGq2QbyIR8myE8kWuK8vJ+i69ZPTRJyLF/iILEh4
         fTaeLl+rCdk7a+iKh8EgxSWwyZ4mDbLorUO6y4v7MUBpf5am5bynjGhhk1AxF2961/6C
         KuUe3Ps9MAWaTG/VIikzZsacp3eeX4DjK06gqHf9NlOONvc8g5KMQjv1lxrgfhPdWQCE
         ebwZELCPfcfY890IyptJPQ3I6KqSAEPx371fEk6T41S8H46I8j/O50lB7BOenrZwGLzk
         LEYgb/TQPOB/TCNN8kq8Ig2RO1ZAeKtHgkp6yKku8BezNh5fy8nW5V74QeUudv8QuVTb
         nUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536515; x=1799141315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=bPqDdMOIHKpmquU1Io8lgi85Ngcp6xKMmn1vvxGPA+2VX4klaDoRE7SINcfGfJn0I9
         DcfTPu6RcGkuXqkj6GtTWEZJiWHEovFkT7ptrhpDPiBjtr1RVNqGX8SH5o19fOu+jL4b
         acsSbi8NNBfsbTQYTzVE4EsOzrDqYYKz8/I1e1D5xC5j6o8HgEMcLvI1OaCymATKMHEs
         k0AlWH5tZ9d3sgOe4TY/ajA1dlCCOm1dZJrz09EjSIUSbiyHn9QBEqB0HSJ/Bzevpzqz
         Chf3MSQT9DRm61zHq9OcqwPcfIWDw+2AL7mh1TytvJSxGislkdyrFw6Y4kvU1NtZAhGX
         6+rw==
X-Forwarded-Encrypted: i=1; AL+hErG7NlGdc842PBepl6sCkcGViAVdGoW6RQANxCozQQCh9kWNtyiFy0Dvu4TkyT7jkoOPXK+HeuDP1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhDwHzjIfxOPZ3NIpHOVps6Yjodztb223xTns8bf98O/PhI2Dt
	D4Gh31PAqxC7m3wDbM7dr05x6Yguxt/ijpR3LPUL3w1+PS9JQVNZi4pcZ4H3oHelzyBL/62hm7C
	ohdhNp/J6cmNxPC8p2lmzLWksTsx9q9BSvSJmcxmWgAbXB4+3iD0DJ29F3ToM
X-Gm-Gg: AZFdTZfCQnA1pG8dzxjObL/ujfncLBrB4ZeZUlvRxTAe6q+dJH8ULbYA9+EYZm2I15e
	KJs25nTqQYbsf2eDU58lrSrAMsplxkCIH8qlXFPk9QkRwj/MEXuiulZpRQwcst8HIeHH63Vz4HM
	rUWhN9enVZ7s4plDU8mwr8Sx83JjXm1CsoST4uFFFEyILWGQ9X3jdnWAb++EvNM0l35ZMr8xNV6
	APrv7UBYMcusM3qLhkAXaurXhwA5/r5/fxoynMFj3EwH3AGMMVQhxj6SZu9aMxuqDejq/D3nVvM
	NDPnQLZbRG5+g3rfHduXcWIBtcK1P79CBBKDPqsizhit1+5PjJM9sBh7nii70Ytucr4EcmcIAKT
	oHMtaj12Xj2xlcD9dkG3vDzQPi+imNQbi856Agblo1Bjf9iqrYxcWhoDv0n01w+J8jWl89AIk7z
	llN83ryCC3xCNGij0WECjLIuODge3gLFzJHI1846dn+rgfrDzfBSkLKP2AwJp7IaoDqzWDLi8Kq
	umRy0o0avrN8YZzh1bycL23AQlLJGm9kicPIyXWhAC6x7M96Oxnu41mtB87sdmDuz8=
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690631f8f.54.1798536515346;
        Tue, 29 Dec 2026 01:28:35 -0800 (PST)
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690606f8f.54.1798536514997;
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm47907612f8f.48.2026.12.29.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Message-ID: <410ba1c1-221b-4cf7-a6bf-b4878dc6b05e@redhat.com>
Date: Tue, 29 Dec 2026 10:28:32 +0100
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
Subject: Re: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228145434.47765-1-duge1256@gmail.com>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 28/12/26 15:54, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> The thermal and hwmon interfaces report temperatures for the SoC, VPU,
> GPU and four CPU clusters.
> 
> The series depends on the K3 eFuse v4 series [1] for the primary and
> backup voltage reference calibration cells.
> 
> I tested this series on a K3 COM260 Kit with the SoC information
> patches applied. Both trim cells read as zero, so the driver used the
> default calibration. All seven channels reported temperatures through
> thermal and hwmon. Temperatures rose under CPU load and fell after
> the load stopped.


Re-ran the load test on the Pico-ITX with this version. All seven zones
work through thermal and hwmon, the first reads after boot are stable
(so 1 ms settle is enough), all zones climb steadily under 8-CPU stress
and decay afterwards, and no tsen interrupts appear in /proc/interrupts.
The unfused unit still falls back to the default calibration.

No new issues found. Feel free to add both tags to the whole series:

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
