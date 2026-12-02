Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183084;
	b=OjWiIZjAK7mkzoUefKjUr1JpJKLoV75v/6HoVMb8f1fQoqDXUskhQe7J6nEgeaMtb3Rs
	 Kvo0SsnD6XmRNsJaCxyZ+H/NAW1guOYge5JoPMf+bTcN8oPIwSVndZYWvQP3lwvSrCtvN
	 WgPWduO9wXqrBbPbsUL5RJU3sfpgIlfIh23UlosBeuf29NbA9mZr5eYPe0uBFMw96Sqaf
	 Y3eDEJRZ2ahslUg7lb28Y5VqnD9Sm8WU35ef/3SwIrA5dAZrw3kibgu5VVqqNwwAAYmQU
	 r89htMZ3wxEkLiJBXH1Vocr/nOAZd9a2hm98IbC56faLieB1LWfFIDqGwGK13xDdrQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
	b=L2iJi1ExhkhnzO5ijxIB8XN3ZoSlCSLnBFtiQTH6nSaEVtBEjjpbaAs8cAX5Ua6GVw+J
	 jrhz91IkaCYsxm6HR+GSLgIyTf5WWjIsxPXdOQZ4TZ6ODPvZVg+nm3PKGOZJxhWuwHdzL
	 Xy6sg92dXPMXPuizc9nO1xGrQiyL0TD2YyRFfYwszEARxtmBxF+wIR7dv3XrTmO4P4iWL
	 mpWfeXYCOOut3l3eUVDDVSogE65bW6JlYjSqZyNd8Ld8gxeIT+WsNk/I4RR7FLqkeVLnm
	 W2OXB/Pn7+yYQtX4ixOlPb1TvzdstTBDlPDlRBgCFR3sCGgLkk+ZT8XrFJDg3Jdz/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8rPtty+;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F13606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 03:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8rPtty+
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b335eeb340so109449497b3.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 19:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183083; x=1796787883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
        b=m8rPtty+HjczKOu0y/8upjANy6GB9tOfl8Ucpy+rJ7DAqAz+0C2Atc5VQUe++JDVRy
         wxxLkrCYSXKZymMXyCSE06avk4zEn9VrrJpLKrTIXR5QZp0UC+4MrXf7ozjhvUorSzRC
         QaJ92wfe34KPALEiZXhUcsMrr2TRfVJJ7RGGl31SmDd/6pd5oJfM7+453AmGeiEHXGLF
         pSnoouj4nNyUiP7bkqxTKe65n6s7AZmb39jli3r3GRgOdVRmoa5NhXJAumsQZbju3pXU
         1JhDCIQ+XfMMEmh/5AUdll6q26Ih65ZOJLdOOnHXd2UXbGUgpXlqA/w0C7POwTsdX6EH
         dm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183083; x=1796787883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ajnt6dCraem2fYvRFqQqWOc0b+bTZqKCtzsQkE8F3I=;
        b=YTwSpvBx7AERgiLKoqS7L2/rqgODYeywfLRR/hW+kKGNAvKF2uJAlKhp2EvvKc9ndY
         gGZE6Ad+bUz8qye5WJY7KBFrLjG7PDr15lm30jOxUUuYMYG7lEEtT4cgZ8MGdpnIpr/x
         iwHCUuFIXUnG7OrYQUV4rWZao3ZgV44n5/RaEPFNTqoP/07C+Oid+tNPLJkTEi9WmfK0
         mg+Q+Dy1VkiynSjwBXtvByqaA44frFJEILhWJwWz2HLsEhWyXXANSGgc2oMRqLWSCKT4
         GOik/2wulitR5ueFm+bA8xJBpxFmLSWV9MhkvIoykj6O7BDIbFlXtgvcgLG3O9nQreI7
         c4tg==
X-Forwarded-Encrypted: i=1; AL+hErH5cEi88ylevrq0DVYsS58nn9IcpN/f/WVVxSbxs8BECUbAlN7SHC0Eo6t1l1E65UfGCxXgxf+DgQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pSVbUglNjukLjDsTw+v6aH49cE7856qZ+sot7trJYrnGbxXOe
	GmthmZQFKBxQbb9V8XGTkJ/LEi5/IGN9eKqCxU2/OzosgFYnY4odjbVx
X-Gm-Gg: AZFdTZcZrpHwC8rTLmQ72wsuQQ0o2tdnEq9QDoH9qwH4F1pbF52LHS6Yko3zqhppFXg
	gVTEhoo2A7CA+tZeTHyKbw3D7kSiY6drGbOAmpRRU+lWGfi+ajzNPoURjO6fsUulcnZbJhXplDS
	aOyV9aMUjlPQKFi3VJvGRXzrGN3o/5jVcmzqUQBKCp3qpdPYSNRji5bYjexuSriGplQaLdXkykL
	5pq3WSCIC7Ec0Uj0k6Z7IzModG41+aDYH7NxY8pn3ouWJV+/WrDJf+UGc2mkJiSOENB56aL8hxy
	yis7XST7xOuQRfRHG8X4AapoPTkoEXtZiE3ZbhvHOSj7zI9QtMkT95dWL4s8R/a6l1bq/dpfV3n
	Vb5uT9FaeARnk5d8xrrNZocTLQHkOF2bqBZ0aBgj25dBwsnIUskIYvvFSOPxbENyhsTLnWLHKP5
	v+PL6sAwEuWcmn48XZYPKhhKsPCwRdyFzqomz9oX/WWEjRi8ZdAm3SMb/PRB+iMf+9Yo1N5Mg29
	or4nghsRhA89tBns6KPyego+DLxlyvStm8MhH91bMijcvZ9tH2itX5PfYi9Aw4FOGAh2ZfZFM4L
	gTaoG+ugXUI2qvYG6LxqnSkkWogt57zgGuGSpgHB0Qrr0ZldVdQ/Q4X+z2S2JVJAPOFPJBU/OnV
	llPKSTRl5IhUBYmAtcvgxwkjIMNXErX2hhQQfmMM2UxxTrNtc
X-Received: by 2002:a05:690c:448c:b0:8b4:d84d:cb72 with SMTP id 00721157ae682-8b52047e764mr144041507b3.54.1796183082927;
        Tue, 01 Dec 2026 19:44:42 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202cb0b0sm155679487b3.23.2026.12.01.19.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:41 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: vincent.guittot@linaro.org,
	sudeep.holla@kernel.org,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	viresh.kumar@linaro.org,
	zhanjie9@hisilicon.com,
	pierre.gondois@arm.com,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	rafael.j.wysocki@intel.com,
	okerixx@gmail.com
Subject: Re: [PATCH v3 0/2] sched/cpufreq: fix schedutil's boost frequency handling
Date: Tue,  1 Dec 2026 22:44:35 -0500
Message-ID: <20261202034437.39897-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ananthu,

A data point from a first-generation Snapdragon X part:
Microsoft Surface Laptop 7 15", Qualcomm
X1E-80-100, scmi-cpufreq, kernel 7.3.6.

policy4 and policy8 list a 4012800 kHz boost step above 3417600. With
boost enabled:

  - schedutil never requests more than 3417600;
  - the performance governor requests 4012800 and the firmware grants
    it: a pinned loop runs 17% faster (the ratio of the two
    frequencies), Geekbench 6.7.1 single-core goes from 2518 to 2839;
  - cpuinfo_avg_freq reads 3417600 throughout;
  - after boost is written back to 0, scaling_max_freq and
    cpuinfo_max_freq stay at 4012800 until a reboot.

So the symptoms match what the series describes. I can test a revision
on this machine if that helps.

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
