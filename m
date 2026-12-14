Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220615;
	b=y+wMCuErvDar2uO4mUgNsm6lVtogsmyNs4N6pijGPVn2EkOR9+8XXN1OEuFy8MiobMO1
	 uwA5KoOwW8Ylysj//o51PrgZp8TFRsXW1Mekv6FlGVE7tvf2TuLh0PORGtE8SK+lG9wPb
	 CtIjT5XaGAFudufW5ZvJPJpdITcYI2iKpNxj5mbrgMP4hJ9pb7MVhi3p/od+AXhIxFL4r
	 1yb/lkS+q42Tu6+VR7PmcNhRF2WUI6zFrV1Z4J9iVynsDF7ifAQgZT98gxZ+gccoXtqIu
	 +HVPMkMkd+Z6kqkOPysqp/GVjecH00RJ5Ljdaqo3OenwODQeURklKInOC7Rs+99NTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220615;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=NYCAnlgCaMFwKHRE/CQUEnyRx8RiNCFW29vH5wrjgO4=;
	b=WDIgx6bB9D5RsNYiksLmr/MSTaj1UDoCV5Byq5S08nLYe9dzVRSCkmQuYOmFxb2CB512
	 2+9zgAwKrVfbOecJfXL1FsLiXO5rtByKUfkROIMjs3KLechQw8xEwytrl+/azZnvlejd1
	 jRV8sgWvpIML5ZEmyF/APRUO1nZ/LOGeDbarnfim0YfQd4IY/gmyYg7YoLUduLbpBk7RZ
	 /hJEzvfREso51iFrXi/4nZdiqwLHzVnpDee6clfhxK1jmVAONqvfXfKD7J8kKNksPJ2qr
	 s4a+QFG1+ReNrvlqPpa454FbMUPI2Ump74HPC4/BONFXAN/+E0auuilNmeIJQkIwKAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QnSq8YEa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE7860A260C
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 03:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE7860A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QnSq8YEa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797220614;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NYCAnlgCaMFwKHRE/CQUEnyRx8RiNCFW29vH5wrjgO4=;
	b=QnSq8YEapAk2PR59BTpKRTyetRjIXLdzXckg+cN8Tf/KwlGHCTQDX6B4UHvCVfi0tgN7UE
	QV6fIq3g+pEnY8o2+uheJRHzt96CKJywktelPmW5f2LNkepLJpG2rZFtIq7KlY830NQGSZ
	l20IkQhYwXLwS9j9C9Mhf6Xk5X//5jU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-302-sQUmss7OMIiho9r-rLyQjQ-1; Mon,
 14 Dec 2026 03:56:48 +0000
X-MC-Unique: sQUmss7OMIiho9r-rLyQjQ-1
X-Mimecast-MFC-AGG-ID: sQUmss7OMIiho9r-rLyQjQ_1797220606
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 11EE519560AA;
	Mon, 14 Dec 2026 03:56:46 +0000 (UTC)
Received: from acaringi-thinkpadx1carbongen12.rmtbr.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 755211800BFA;
	Mon, 14 Dec 2026 03:56:42 +0000 (UTC)
From: Augusto Caringi <acaringi@redhat.com>
To: linux-acpi@vger.kernel.org
Cc: rafael@kernel.org,
	christian.poetzsch@kernkonzept.com,
	mika.westerberg@linux.intel.com,
	sashal@kernel.org,
	linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Augusto Caringi <acaringi@redhat.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power, EC.PUBS power resource left off
Date: Mon, 14 Dec 2026 00:56:27 -0300
Message-ID: <20261214035628.2306816-1-acaringi@redhat.com>
In-Reply-To: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> Can you please ask the reporter to simply revert 29f3bb41bb31 and retest?

Following up on the SYNA3602 touchpad regression (BZ#2592640):

The revert of 29f3bb41bb31 did not fix the issue as you expected.
Further testing identified the actual culprit:

  bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for active devices
               [ Upstream commit 55b2b8af704f ]

A revert of this commit on 7.3.8 was tested by the reporter across
4 consecutive boots, with the touchpad working correctly every time and
no "irq 27: nobody cared" events in any of the logs.

Our analysis suggests the i2c_designware controller (LPSS I2C0) goes
through a D3cold transition during initialization after this commit,
at a point where i2c_dw_isr is already registered. The D3cold→D0
resume appears to generate a spurious interrupt that the driver cannot
handle, resulting in IRQ 27 being permanently disabled and the
subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
autosuspend delay set by the driver and the ~1 second gap observed
between LPSS initialization and the "nobody cared" event in the boot
logs are consistent with this theory.

We also noticed your patch series on linux-pm ("PM: runtime: Avoid
suspends without respecting autosuspend delay" and related) which may
address the root cause. Is the linux-pm series expected to land in
stable, or would reverting bb77d679bdf6 from 7.3.y be the recommended
short-term fix?

