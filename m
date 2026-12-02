Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239350;
	b=4pp1CKKlhawGKfLZOIBLe85qj6JuEcYp4916Bq6r8UMrIF/eaXZ+QPImHw/IfA1IxLd6
	 QJqo22zDDkxGKKluQ4R09SFoFMny1AQpW0bZ1tXVURmRYrSVCtr/cnhfuX+VXX7A2pSw6
	 +wQ7mMnoHVFUkgF3WAP8KmZ7MO0Qh7XG5v+ea1WQPl8qQQFOYbNT5cqs9Lwl9IRw6UI0l
	 G+aqMDVXH8HODHJR7t2cqJTeyyOEJCM9sw9iQh37lWlrqPcnFp6/y5QzYE4nEmES+JXr7
	 PnauhGCRgd3NATzYw0u5TsETZYUkhnqXNtpDsGB82+KQ2PH+PXRdMwtRESme8nOYI8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
	b=5F5ofph7F4HNYHtxZlZJ/UGj36EcvuoLMijqpelOpd+2V+PZhtIaaIjCwD0ghtW9j21Y
	 QU/xaPR6+73Oc+rKTia/3RsbnI79aPimqRJk6mgJ2nKz6+Prpnbki3aCi9JZjYoNQ2qub
	 NhpgVug8kzPu5PJ/VqyUG2f7TK7kK1Z76ttGvCLWojFFspbF8xNWUd+N3eq1+4ahCFUXd
	 kFMyWLowsaIdJrbLrr9PRqqAWMgqEYtd0Q0WJCF+hFOH3A5+0iY8qSvoTjb5f0RhTDBmy
	 sVa474ERqiZZ1LFR7ktPjt0fFp/BripZewrqfkZm+UQbKbJAwC+Qbbrb8nwAA/RA65w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="aS/xnkH6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF8B606A32D
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 19:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aS/xnkH6
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so11203483f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 11:22:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239348; cv=none;
        d=google.com; s=arc-20260327;
        b=s268vT4Wzw/F8IoVa1wGZdkp9xKvSRmxdVWYIBE3w+iw9wKaRo/McLmcUJB/UJ049A
         wuJXXA3up3jIbNKAELHQQLSgIZaees9oDV5E26xoYqzX7LpoTrzX9WzXtJe/tektO0jB
         Sl/hVtA+zk70MSSxQrDL843Rrv/PpKT5RYb1EYnbAbjjC+fuxGlEX/c1wEdd/3nCPAgk
         PZOAnJjeDhsN9utImIfEX/TCDcXSBTEXw6FxJpQ+GYAG6xb7IeuBct01H7hpCt2O0fj8
         deTAYQtpk6R+Q/YB5f4ycgTmjlWrM5rGtlMc7jwft+KqzJ7sJRPobX7YVVyT2c3H/k3P
         50VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
        fh=2pd5054GL5Pxh+lKolBYXT7QBkoQeCiZhQH8FX/K4DA=;
        b=PG1WReH/G1Irn077YGahuPjB6AEeM+1OTsS5SFuieSEtJH/PQJMVKEdYT4v1n2rrrv
         8hk/PLRrpINdzOM+jrUWX+EanUk66YIVjhQdxghJ355R5AAknBxiD1p2igsM1ApGJ2Pr
         d7XuMvZYGZwi/ifn2tqPYwbbYqZTIEZ77M6sEMbEx/DwVhY9NhsdzJdgPuEmd+oK9JFU
         eYFXOOLwJZ3GOGGy8DqAp4ewD33HLb0PpfTL/38vyBBPYoOJ6yp8CGEsMgb4gZzKS0Xj
         0jjc99WJDEfMlf/wUa0f5264URaWt0bwScF7yLfJwsvGkNaQt1e70/Yo47XzaaFeo+Wd
         Qr8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239348; x=1796844148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
        b=aS/xnkH6Hv2V32pwSNkfNB33jqbXc6o1fdn2SkZ9kgMyWebV36J+A6NxPXjoDTP4eH
         BmgRjNQUOaOI53gBWzY/Yh7ydI7/6dXST8MojgHdqsNMD3GQhQ2DNAmrXr9tTAOcrXtG
         vXRliNTEXP411/Krx2kZk03JkJhWAa6hk6snW/mfNyw8iw7TFvsC3iJHjGNzsG8hnCfe
         yIfD1gL4JJ61ERHj4xZ54+fI2FF8QiSRT+uWEr/bCMbgk4+Fl+uzzhuHbo9sDo0Pz4Cj
         kOMfH+Zfh3j+OsdF6YLJhE37cY0FSrAkTlf5iFYmWSy1a+Bx8ymzwFcfCCD8l7upxyZu
         R3uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239348; x=1796844148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
        b=BFLEwU8LVts3Ba0ex+282WUuIj1CGOLto5/4f9760UtL2ZwltnnCELDY5F4yq2i2rL
         5GRG9AB/Wx5Mi6Y26DGlfgXZtYWPulQ//J7xYGVNupy+AiiQJUxKFR8Sil4jELLuBTIp
         /7gv4/Px+4BSbrkoB4mu59P2GrZJkvqrmWGN+Rl6E/fcKGZMR9R7D/fhtw84kin2/54d
         +yrEbhcOg75nHMWLEnJ0tKqUnLqbjZ6PfqtBXbtMpNMhDABKQGi5IFiyj5XSMF18tg0B
         ehZw9yzviRWX0WnsZ6DECDISUCXb5x69ODoTaLF6cRVITYryv+N6++LF7fMc7rVNNU0R
         0kOA==
X-Forwarded-Encrypted: i=1; AL+hErE63wtfbRCDdduPKwxOJRpDvJ4a0BzVzRKYiCL9HokKDMY4e/8BySVkzVlUCTyyR80cuFvsjRvgEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XwxI186t+MKB8XBf5ciMkJ7wt8Yu92U1yzm2GeO7nMH6k6CKm
	V1/E9/CWZDS4O5s1QCl93eNlrQwrzPYH+cJmb6KFL2D76qV8aDYNho2qo2IjcABxxc/DQ75KBk/
	uyaJ1SM8AlApGUwuWLdZiRTUbavljbkE0pgF1d5IXvltcCvyM+RGk9sA=
X-Gm-Gg: AZFdTZdQvW4SnFOwwy2sylPA9FCLuLi6eLfQaVKMcqeUcAXqbz9ajr+U2Moqdqyx2wZ
	ZjvR2PMCZcOXxePS55xpc00SVTDPiJ2+wmbPtB3993Qm3zpTfqtE6+edrWXDITJL14Z5xeW/wRA
	p2wrX70ohjc/YYPEUdhlwlcTWyVtZUhvWO34TqopFAkgai4DPV3hDAO4GzSeW+b3ezvyReNsN4T
	63fox3jBZgnAxMtnwIngZJo5+MGEhi/gTbfRJCR6ETbWkDLpL9xuUUywmkElwP0+HJoVn8G1xHa
	oRn3k8NWVIfwhQNCyW2GnVOd7yAlHoXDIOV38slN3/oMQUJ/2FROtJGPPqiq/bDI4/tvbIKI5gm
	cRnLJuDIQuVWg+BW9gEfva1Aw/Rci/gbsM3T6Cz8vCb6nWrM+apOvtxVG5gaZVyLQKU5LL61d+n
	14c3qXiFsgLqcwR4vSgBzpfsO046wIzLaiCGjaUCdVfpK6NNuQfWRdqEueFdvZi1UrKzVZWmE8Z
	vy6PBGRHGHYnN0mlqavKRIq9KL9QYx0WDOuszZfZy4wHPCP2Njuteo=
X-Received: by 2002:a05:6000:2088:b0:4ce:31be:15d with SMTP id
 ffacd0b85a97d-4ce31be0e38mr2642823f8f.11.1796239347732; Wed, 02 Dec 2026
 11:22:27 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-9-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-9-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:22:16 -0800
X-Gm-Features: Aa3M54qy4qq_JRKqBQpBSKDttXVYTH6m5CCZmRn1Lvfr1302PorT0TjtW_2ftc4
Message-ID: <CANDhNCoGHrVJrURRPv4A-4v6PDU3UrQ+M=xPH3_UusN_x75jsw@mail.gmail.com>
Subject: Re: [PATCH 3/4] alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> The imminent alarm check is in the device suspend stage, which occurs aft=
er
> freezing tasks, preparing devices, and suspend devices. For a suspend
> attempt aborted by an imminent alarm, the kernel goes through a relativel=
y
> expensive operation of processing several suspend stages and then unwindi=
ng
> those same operations.
>
> Register a PM notifier to check for imminent alarm earlier in the suspend
> sequence, at the PM_SUSPEND_PREPARE stage of suspend. This earlier immine=
nt
> alarm check reduces redundant work such as freeze, prepare, and thaw.
>
> This significantly drops imminent-alarm suspend abort time:
> - ~220 ms to ~20 ms on Pixel 9 (v7.3)
> - ~90 ms to ~0.1 ms on Pixel Watch (v6.12)
>
> Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

I know this issue has been lingering for a long time, so thanks for revivin=
g it!

Acked-by: John Stultz <jstultz@google.com>

thanks
-john
