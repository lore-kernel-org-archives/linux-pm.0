Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=IxoVh2DkA1dEZplsRRUnlZHxlG4zNziq8qiqdNAH8ssSPqHbGqmm4poEq6N4Vh/2UWeH
	 W/l+9eT0XphRP92qkDY7hjNZlqaJb76wi7V2BtdSgf+bydcG42WGYTppEzNzwZqtEXeRC
	 KNlaWyA9Ke2X2jLutWyJfi3jYnkLBBobBIw8m6wtvhMbBJkvpU9fqUXhw+ZFByk7o2zjW
	 EXDRkL8IEwjYVz46hKA4xYDEB40ffJy5PiNYv+NkvEcfVSzJg/CODWqw1gi8V8lMfho6W
	 lVw28DO5OL3CxVmUiHyFNh3zkAVE7Vi7lppOmUY88sY2efbU4NEnoJe3eCDdBjScqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=f4O6KFfpGNbV3YwKSBfDqHTBC5NyxF29npMEpbOSc57/dOJ19ISgPkxFe8VXA/yk4epd
	 /QiYVJ3Az//kt1LSycpTFwdpjUaQGIcbSacllhK6JAKKaQoisTk16GWe3m3Ay1SiQrrnB
	 ZWAtlHt0E5h3htUxrPPQkd8zFXK6BnOPGgZ6B2HTttSdcyagAc+tPdDoUUNJwUiIt5pPT
	 TH569Q3k4Ky2FDy00JbnkFJHc5SD1sEL71hP6z4dmR1/FyodHnDWFy1JRZAZPDQWVFSGF
	 cdvImtuKE8pnJ9vh4jEZQDBJ2+Tx4Vus9T2wnPbYRidl7RaLCKFQ7kBIYfq/tPsJEiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA063606A332
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA063606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386c71feeeaso1723196eec.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=R1/olNyfDthqptKIjDQcyWZbeWbyiXBoocuGw1RhJ2wk1TCnpnxbMrNfU+1Jbxei0+
         UvG2ifWc4rUVJSWukeMRK2YLqhn1FWvCx8c9fJm5eviV59M2+iWWCnqOJhBcNk7beX1e
         EsmVhAfWUpzc0T5LN/AWI1EMwoMohYM3VGi/zQPMsZl5iJW9zfClpmfYStq7NtEBMuOH
         tH+b+jDntlu5LVn1hMxAwxptPJHdbwj1Y03HmuJ+/njw4MY2P8Y3cTNo0aolny7Y5uk3
         07FL9KkqK6lxQbnEa+crY0a4nAKDBA8z3aoIK7jkszRBQMS3vwPmgXfQZhXGm+UFVBTi
         g0wA==
X-Forwarded-Encrypted: i=1; AL+hErFwmXgDmpocavbcrVCsTZEKiSfLlQk510nMdK7jPAL61S2b4J30Vm8fiI/wcrrPH3DxHDGEHDeUkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFZ6a0cSBWqc3QUq2xABxnLlKTBbR4PieoIdqQmHIOzxgWmslV
	snKboHEomuNMuogyphyPeaBika83Qko3ux7/JCHkCDDUJThhZfXNke8=
X-Gm-Gg: AZFdTZfp0m2vkgurwBis3MATX9py9ub72cxwkavklXH8WzpPqaE5Fl0QnRE5UTDHVIo
	mSpBpmMd0vruhE7z/Ju95gkxyYfsXI67R1GHB4hoXgH+KtnxASoqvFrZP+1hIHaEXahmziOgNyF
	m+7KFjRZE/RbbePbgegUWamBKh4tYObIHE2XQIgZ9hd00F9UiRJ/ypVq4fVaM5Fy7rGYlvNH8TB
	0ks8xELiBVHpz8zus6zfy7me6KlEZdluJzTPurfzFp0OUiLIsLoceB4L4cP1Af1xRpSiVTK1o1S
	Dn64ro4r3jzd6On9213DOj3c+8sFNltnWMecrwDyUKYD9PxpVjMXUIDrvJe63U+uLg0cZT/fLbl
	PdfG1DDlwiicDnHMKjPsYkBkd0YxzzQKAbArN5R9NBXBWVxi4PzCZJ42HgeZ0zAxs6qKaM0fCBq
	nEkqP7iEdXlmHSSMC9ROxrt6cW3a4X8NB2HUHfUVoBuYkG1HHhh1iug1o1JrxL9ppBbjv6dfb5U
	XcgYmWD6NhI+/FPVnaf+7rSC4yGxd3Epz3YDLVBZCnfleKS9LbjPaqZHA6O9JvFO0KDSB6Hmso/
	tlrRl6BkQhIuJOtlaNwH8Iqhb4wjLWUYpCScysWi6vpOKQh4g8c2zNU9/ojxwg==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
