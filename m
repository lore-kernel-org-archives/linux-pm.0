Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721352;
	b=3UGymtfMZsHM2oTxd06022JE7ArlxBdylc33xzppcXi5M4eCCc10blBOBd3YIgegQolr
	 qrcefP4F+RgKb5TF4BCVXttPMJl7rIDpziYJX6vZDZhs8eZEbexaQ75EmZISR3cTFrVC3
	 01KdHiUO8tA+Eea3KYO17xfPIds87kODMBPi023cS6ghjH8W+aoT8prfDC59AN00DdnxB
	 ortOkepKPCTW/Cfja8WXK19LyXTG3/dT/D3Qqd0uhqAJEPDg31a/z5ZlUaU/gPO0kkZmv
	 PgplwNEsZtIHFhbCsFg8XzrRGa6WwYTdIhCCNbEpuHhYiVWg3QVV/8zLJxGiz0k5iLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
	b=FuXbi9Rf2KSNVyEGDohmx+gwhBPm5K6k9/b2msHX8nFcJnsNhTm7kYxVdXuQOPiMG3qu
	 srAbm9gaYuqYSYBJNOBI3pHxFuCen3PTZzMKWYqQR89xPVvlFDiCZSabgybXopwJtEjT8
	 TUVQqc2u2l5zyDMUX3QSshwJYgpliqVEQRT1HRNYYi2op3tWmuv+lF8ol5qW7ixj6xrh7
	 /kS3HfrTbTOwkdcXZGF94fOYre1ede2mUb8Px6hJi13NxFZN4RU/3ddY/YrUN7DcRfU2n
	 BfW0LedbfstxIUvJYL6jIjW//WRRJGQssGYrZ/laFgt/IYxMbjpXSx3qL9JuAkd0YqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA5A606A32F
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA5A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so4375518eec.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=pVdr7TWbtWXQqI2/muoe/hC1NmBDrtcX6N3w8WbkoVuGEHhXXHAfODuMnr7LS+c4kg
         rI02arrb9u8BOVmMMiehcfRoVPqrQgCfp3BzQmXsxV2NWEckaehemdexgf7eXTOUgFak
         6M0eh4RGmqFsK7dS3y0RkaQZndCmT+zUQaJSMl93yyNXH5kuGtS/tSFDxD85dxPUJr14
         CG7CBBWB/G/8LRoSyOqB2EKsKk0d7kYtxZonRfdLbnAQW2zxmj2HNCSn7MxsD7/y/NP4
         iXQcmtYYYTnqmlA976vEpjuL4cSUENbmMfnVkw4soEVuRFyTY67IkOsBinSIN23XlXlX
         xA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=Db5Movr51+ANPDtr8HwYY2XUTBac+dSfq9Qqhytg9tSiUfemldt71mnW+rBezS6+ji
         +WZBQKJ/QXHcciiIdnBxJi5g79eCXxmaK8tEpUig6K1mwl9PmpWzVFdw7NfMroK2JXe5
         ie0mnws2z0+JZBfr6hPmGRXUPKK/SJ6urdCGBtj2LiWhnKlVYAke5e4kT5UXDx6sgDXQ
         Dbq/fvQM9b4Q26r9cNE1f9yAg+MYXEN7cIck8x4P1W+J89B8z/H8p/e0diz7WeX4Llj9
         Hn+GxAZMrYR/MqByZqCBoVh3cRcmeW/b8RrHzRxNI13+uxc2KpMvGh976BCXJBAqCXPa
         Q9xw==
X-Forwarded-Encrypted: i=1; AL+hErE/kDRdsmzX8gYXxioImLxx7Xjk+1hYF/OLZ9A7vMqOkTb7V1aV+dZyGyYEs9chGQWhyaxlAz8AVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHseR04U3JxEOCGLFjFQnmdKgjKoR2ODPdVjPGGWPnqw3U8iw92
	3qNhMXA0s/NGUvdmn1FRF5wzSkA2J9PWPfGHJmRhwdql+6RB2XWQz6U=
X-Gm-Gg: AZFdTZev4WR8fGSbZP6mRs8FQnotikNF0C3GsLGfH7acY4V/CihjkdxvgdYWT0IhQVW
	A46HQPZ8DytUa7AfvWVRZmpO3UVnACaagdYKwVe6pz1JTOL0lP3R7oR/aahF7nJjHUfZmkqMlik
	NC3haIYuGMVs2TY1C1qAq9jMzk4J35M1VD0blvjyNtTgn6k3H1OaDX15OUPfT1SB4REmzAUXdp9
	LGSpKDEz9Og8BYDyTJNkCAutsi1xBsmOmJPnYe1LOq9AJSTFRrF2Vkqje6f30U7ehH7CPIqrTQT
	65T/CBtdtI5ph4O2IWbdfXp9X9uOYvTmurPEIBC4RTnl7lF5BD1kpWqIxJKVZLS9AcA+YY/F2Em
	3n8oOodS8M7NaDDawGx002XczXekFhvIFMpWpb2DaNm6JQP3NZTBdJtuzx0mYuw5KqLEOZxahw5
	tsl3T6gTp2lAsQSr/Q3BN4O9bX1mqY3D7FFHNiVzRath5T3iymmOiKkWfky3oc3jVdMgnvgzd3X
	BylUrDt6nrFVXkyOBTRECS8nIWaWLJs1juUzrB4Wd8l7JPDUk/5G0bwZ+i2bHPNO/+QcO+LKPh2
	RAq1Woddjnxq7vuViPuhD7mL9OPsjN7R1oJGgJS5DfhpW3N0QQy2ej1pqLdtB6GSARPYIxVlSz2
	J1Pm2W13mgI4=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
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

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.
