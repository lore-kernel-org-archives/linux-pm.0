Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519591;
	b=oD/1SP5eG3zx5dV2yvzhA2ybEicHISXSNRqOCk1F2GuIjdfQNiwOPA7RVE9K9PoeKfkD
	 qyyoCxdA5YJJIwTeSo3aF935cDa4JYF/+A02mOy1+XNvXD4/OKJjrNT0kuzojEPCebiNR
	 DadHPLEfePb5ImtjAH6q/Jhinkh89crtc18jdzIdM0Ny+1+8Xl1kJC4CMT3FsiwviWCQ7
	 OHOSC3kLZmCgZha0p3IsIX744iiVhJ6RS/KW0zXIVvNFx83wTtKDmJon7zUiy6PN8B3I6
	 xF7/vPu4OGOl5IFPyDj47oWdzJmappUUdmv48jc8wjwj7YtuT8VNr7DdQP3dlLczEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519591;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
	b=OVWE84pMRgG1zj9aW/1yzEogKlyakdE/RG4xZLi7KnYR49F85xFEgphE+UpEaKA+P5jD
	 InlTtMAujUBane875yPKKXnToubfIZHJ1tDqe1yRuQWecRgDqL1N4AxnW2LaWxgA3CWvb
	 hpS7XH+e4me88hLN+ZVhdFEAr0sYidDQJT7oq6SqJUoHehPqzSMS9jKuT9kvgZGA373CB
	 LlbIYnXGeG6SsDAYfUu39xeYmtoj2hkIVkJHnqk2dt6taVJhRyN5U2w3zwjoxLuZFrHSx
	 pW1CEIASlZ9Q9S4UNSv/OUl2LNf8ZKGpMAwO/K0hZ/v89djtLc+sszVWWzkxU9ZBIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=htDdlsNg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vd9n2ern;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA33606A32F
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 14:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=htDdlsNg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vd9n2ern
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797519590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
	b=htDdlsNga8RuJIsH4bJ29SoZU4nosuhAZSFIGjs9g8A8upbh/jjrKunQAHU8XA1QhQZWY1
	yDIRHCwyhX7Ct2hewv8pR2qY/rJZn9gY8iPRxUijQe0jIXOzlTfcL3B2VpL4icHazx/vH6
	VUeVN83P48R61obkVba1tyhodvQok/8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-113-G1LggNqpOsirnr019nHykg-1; Thu, 17 Dec 2026 14:59:48 +0000
X-MC-Unique: G1LggNqpOsirnr019nHykg-1
X-Mimecast-MFC-AGG-ID: G1LggNqpOsirnr019nHykg_1797519587
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc0a182ed9so10087195e9.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797519587; x=1798124387; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
        b=Vd9n2ernASK/I4zQMxYNWC4R800jP+9tRnVkgsYTYUnGbOKLfx0Udiuc/QHFy9oWAe
         p9WI1SfxpprF5Xnv2l5uU5v6mcBPhHPpvIxs03ZFllhGuVd/iiF0VIsPA+9e2SpWt/Qp
         r53EYXcYkkLFvH7D/SaVbRmOlk+V9Qq7TXJmCYET3fUxPSh2N0X43jCWz40hyj6r9Xb7
         HRRm+dZ2m7lX7IhVM3CNs7fMidmJ3e5+LdQUSdNkZxfr6bhTDxZjtRKRVJzmjg/Btn3D
         gcFfENrIAlM65wX2q/A7cnpoxo8AoEHaMknK+CrDl/QYS2wqSJgaOWcRCLXavbyd7j8i
         RtQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519587; x=1798124387;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
        b=haT9e7ix8UthV6igO/vi4N6T6paqp9CipI+qXyafL3kK+T9Q5yvt9Z12kyS+yUZjrT
         8DstHNQ6XYefTRV+nF1YMKXwW5aYGkzcXhG3tO47Thftgri2PydLwo1aZOaKQNwRCvBG
         z10VRoF1h/gn7nnVGi9TRiFFHCcd/Jjc/7YkihFnFMREs4H/Oj7Qp4JuBeaR8p6cfpN5
         x9skzfPkqXYidhqxs1xSQFIoNkLeGrIKXci3KXAGjZ0LFSEmBUP7h/UuvN4y7ZKWXVBO
         KY1w1O+nxatB4kRJ2KMV5QnohK5NvhFGVieW4WNuZJFBaTEKUt3epfmt57jo8yY1LMC5
         KhEQ==
X-Gm-Message-State: AB4q+uEPxwOhSKiiAtiTgGsABxt+w/ZHa8J4ZntaYN/ajr/+Tx1k5Oxz
	V1nDqXalkVLRsfa6jneiQNokYnp8xvMVtb0eVE6rvayFkKmPF4uqVSuDPXqri8Yq/WsFCOmAEtX
	Pnc0V8kveOYaJNzoaSxJOPufd4v/D9dQ4flbxnASz46Hs+y0DDbr8Fjw0EWvJgQwYbqc7a/dEGq
	j8oy1m+T3yrj2XWRF3VcNCeE2VnpM83xwvyN2yAuwOoX5AMvQ=
X-Gm-Gg: AZFdTZcmwTro8ZWPSu13qcPuQZahbJGgfY8nMZQ970qFH+0BaCOoscc6HL5L3Pw7KX2
	31pq7ifjKy/0KXT3zFt5U2K2p6Ex57Hk5xVePRPWAK9w5/WuRV/YVyPG9T464tgQA+j+CcOTVke
	W5CBajQR/fvz/CvU3Wn3mcZrJoAK35u5+C87AB4rWSZlIfVB8E5YYJkPpdaEyNqRUL9voK3MWSY
	fHmsPRh1dx3NJVEKZ40ry4CLkDQZbF+D0N//gv3S6Kj1UrtKTrKKYwsAj8Ocr7SQ4RgzMy2bGCe
	scILp5nMAELZTYt1fzvOmmNvRvByY3U9AeFHPevkbeNzQtogL0e0s5/n2OORer7O+K3Okq/yQfK
	0gFbSwBXa1lnBQ9/Q4KEyCs3KuKQFN/2J8eS3/oCPWgZgrJCFu5VqMIneLn3Hu9TJooqqXx62lP
	FwTc6jO/r62TMreg==
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr29582475e9.28.1797519586831;
        Thu, 17 Dec 2026 06:59:46 -0800 (PST)
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr29582035e9.28.1797519586265;
        Thu, 17 Dec 2026 06:59:46 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm14587258f8f.36.2026.12.17.06.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:59:45 -0800 (PST)
Date: Thu, 17 Dec 2026 15:59:43 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-rt-users@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>
Cc: Tommaso Cucinotta <tommaso.cucinotta@santannapisa.it>,
	Paolo Valente <paolo.valente@unimore.it>,
	Andrea Righi <arighi@nvidia.com>, Phil Auld <pauld@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>
Subject: [ANNOUNCE] Power Management and Scheduling in the Linux Kernel IX
 edition (OSPM-summit 2027) - save the date
Message-ID: <ayP434R9t1GiSUGS@jlelli-thinkpadt14gen4.remote.csb>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Power Management and Scheduling in the Linux Kernel (OSPM-summit) IX
edition - save the date

May 3-5, 2027 - UNIMORE, Modena (Italy)

.:: SAVE THE DATE

OSPM is coming back to Italy!

Please note that this is a "save the date" announcement only. The call
for topics and registrations will open in early 2027. More details will
follow. Stay tuned!

.:: FOCUS

The IX edition of the Power Management and Scheduling in the Linux
Kernel (OSPM) summit aims at fostering discussions on power management
and (real-time) scheduling techniques. The summit will be held at the
University of Modena and Reggio Emilia (UNIMORE), in Modena (Italy), on
May 3-5, 2027.

We welcome anybody interested in having discussions on the broad scope
of scheduler techniques for reducing energy consumption while meeting
performance and latency requirements, real-time systems, real-time and
non-real-time scheduling, tooling, debugging and tracing.

Feel free to take a look at the reports from last year's edition:

https://lwn.net/Articles/1078697/

.:: FORMAT

The summit is organized to cover three days of discussions and talks.

The list of topics of interest includes (but it is not limited to):

- Power management techniques
- Scheduling techniques (real-time and non-real-time)
- Energy consumption and CPU capacity aware scheduling
- Real-time virtualization
- Mobile/Server power management real-world use cases (successes and
  failures)
- Power management and scheduling tooling (configuration, integration,
  testing, etc.)
- Tracing
- Recap/lightning talks

Presentations (50 min) can cover recently developed technologies,
ongoing work and new ideas. Please understand that this workshop is not
intended for presenting sales and marketing pitches.

.:: SUBMIT A TOPIC/PRESENTATION

Important dates and instructions on how to submit topics will be
announced with the call for topics in early 2027.

.:: ATTENDING

Registration to the event is mandatory and is scheduled to open in early
2027. As in previous editions, we aim to keep attendance free of charge.
However, a small registration fee might be necessary to help cover the
costs of organizing the event. Further details will be provided when
registrations open.

.:: VENUE

OSPM27 is hosted by the University of Modena and Reggio Emilia (UNIMORE)
in Modena, Italy. We appreciate UNIMORE's generous support in providing
the venue. Further details about the venue and logistics will be
provided in subsequent announcements.

The summit is organized by and for the open-source community, and
everyone is welcome to take part in an open, collaborative environment.

.:: ORGANIZERS

Juri Lelli (Red Hat)
Tommaso Cucinotta (SSSA)
Paolo Valente (UNIMORE)
Andrea Righi (NVIDIA)
Phil Auld (Red Hat)
