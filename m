Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578039;
	b=t+cYSwoRKNqwzo9DxRnfDgxQBY+s3TyKiWE2Wh8DufOr4E3dE3LWuDQvkE/5oDnCdkr2
	 KbZ9yW7fwTneq20WqrxbLvtLiK7D/g54HuN6hAhMJOKXEW7sfNMEeqxCXkyxwTu7NpTyP
	 8ZyaOZAUMVnNROfKFh9DKafXPaPd1g4F3KbqPxz58yR2+t4bTqoOe550u4synpGAwWnAs
	 zPm+n+6NwgVqojTTUJ97YBv/bDdYZd2kJqc5fJLIluTpW/R9P0+Oc923XG0TGVWB5JxMF
	 RCgo59F63V+UO9bqSJMgpc2W+Q0WcKohuqywg90h4FE2ItSwgBNBR3crpbQc2BKSmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:Thread-Index:Content-Language:
	 Disposition-Notification-To;
	bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
	b=QuOHDmfSQEL+BB68tbQnYrbpKlZxHqqdOU3pYUpMX+gZRAhBxAF/kJHpJuZKK6yXgJM7
	 q4IUQu8VSa4+JIkavHXuVuH7Jmwv8CyY+NSASF7bDQwJqFYVtXIsxoAtDkZcu21mw0ffg
	 6Hy5vwCBz9mUEHZAY/mN5cXMD6qiX3Lw72sxiP2sYk6M2ZYoQcDT0Tb1B05It9JoXxnbM
	 UZxo+5QqLr9xSkoioe55wb6KpxOnOwz1igOuYZJrdD/mOrUegeHdRI6OD49XUXIkoGOon
	 g3M23Dll+El+4vMWpBF29MH79VuN1B0zcJHZn1LGbHskqoKwzuMP6H9Km+Kk7XwV6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eQ3z1/Zs";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA0B606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA0B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQ3z1/Zs
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c71ef500aso117091085a.2
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 23:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578038; x=1798182838; darn=vger.kernel.org;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
        b=eQ3z1/Zs5r+wsZZXPeT+kvSSFgOEvm3YRf+Q+4PJwwd9Xt4XuakzO33YbxzguZbbHz
         /Wf9AampomT3dBxNei69GSqiWlXyf+Nm/Z4NIPmRvgi/9CcsrT1rN0bWNfVxXroChsfM
         XpoNdF5RE91umlIzanSx+sytIDlGbc6/tMuHs9sYOg05JvQ0KblkLEIkP2BOcuvHtBrU
         vVhWIeR/SvIAbJUEKtTwbxetxZa35DyOpsZy/Heka3ex57Y1P+tqdtITFrSm1pS3xXjP
         KhOd6jhgwS66Z+1b14bxfs6wfi+FzNzIoh0MbuJdOv/gyTpZ6bVCe+ug4Gzzs0JesYLT
         koCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578038; x=1798182838;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
        b=tKMgpnVhoqlMgJjut/WE27cI2Soi6+YXcFWT2dVhNy1ccINtFYbuLlGsT3iaBbOZ/A
         Y46uMPoDTPhB8YMMnhLA865oCRNhxGlYZmlmdo5LceessT7Q5GcKna0hsLxitG3+yEet
         UJhjkCGw6usYIkljPtZTqgNEIOesYB/GkYoON9Lxh2mD+acZLhO7SBcMNmjQch0qr/ze
         E+iNnLhbYVcFhM9lvPKqS+EXFtXpgSd2asJTsVIAgmwnsdRzs3HViv0tJyBzl0D1H4NJ
         zzYgbVXaNTRD/Dd9neCLHu2O1adqTAzgVZA91qe8vJod5I+fZa94ebh5NJxg908ClZyd
         9bjg==
X-Forwarded-Encrypted: i=1; AL+hErEPQPXBE0jPD6RKLpMQOUg8c0i/1nW0zOUcmYidX90dePdHicxfnKzaqhLTgFWjfJAM9JsYEmhrdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPhpivSmTK3N4XXwq2QKaV1pTSnPjdMTgeVkia8ji8ye9/Dy9F
	HL2/v7enrbRmpjnJvWXsBAtagtPHY+NIxwU99sVS2j3znoIFt1lv9r4P
X-Gm-Gg: AZFdTZdyXQl7Sg3p0+cw0k8LgYgNvLRa1GiuIO1gq9YlFtblNvruxC3YSJL/+FeaMcI
	hGm0hwzAF6Ft0GuEGkriX6OpPE2Kn4aDh18XMxKFjowYu3gh9QLv0BxUrt28bXLUnA0T/5ULSYY
	QWFhKHLaEX26TAheaPxWZ+qB4vlkAMJwkyoAy/TywKmHoKjJRIo0YAbuISeBEJYFSBDvmCXrcZb
	/fcZuc+e9ezgXf81JKqDEz0olLfDh41PkkTf5F11uIyuKvwr30GcpNtx0vDuKn4q7IIqUTfHvdK
	vpKkG5VkDGJAoZWNcbQm3+A863XDE1MhnaYtfIRnKfLDHhDOvWh8RfxYlTVHslvMCQGT54uJV8c
	0+JVIxKgMeo+awJ02OCO1O1fdu6SJm9J4U442pCSUTVf4CFsW0TNbBWOQwZdJbZ8tRhRlyjYp4R
	gw2o/Hd/hCP9llET3+0VGP6wN9D4WLGVPYFQmfzk+pxZxZA8yfNqpQ/XDCeNlHW6MqBQbCmrZBy
	5aVTmcHV/MpaKdCAHtyHRT/e2hjsWyLw+nfyFRkxCzMYQS+zf/PqIVNps3pIEm71lxncozUtORW
	wsKj7TLIlBg57/vNAA3piOFnv0HBekZRKC1WzyxXM+JcJujNlAXPqfulHGOOKUenNMHQYHG3l1h
	iJhEPC1c0xoJ+c+66bPAL62ZGbQ==
X-Received: by 2002:a05:620a:284c:b0:94c:901c:85c3 with SMTP id af79cd13be357-94f11efeeffmr809838785a.51.1797578037579;
        Thu, 17 Dec 2026 23:13:57 -0800 (PST)
Received: from HEXAGON (pool-99-250-26-42.cpe.net.cable.rogers.com. [99.250.26.42])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f07df7asm598627685a.34.2026.12.17.23.13.56
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:13:57 -0800 (PST)
From: "Joe Curzone" <jcurzone@gmail.com>
To: <marcomsousa@gmail.com>
Cc: <Alexander.Kovacs@amd.com>,
	<Shyam-sundar.S-k@amd.com>,
	<bhelgaas@google.com>,
	<linux-pci@vger.kernel.org>,
	<linux-pm@vger.kernel.org>,
	<linux-usb@vger.kernel.org>,
	<lukas@wunner.de>,
	<mika.westerberg@linux.intel.com>,
	<rafael@kernel.org>,
	<superm1@kernel.org>,
	<westeri@kernel.org>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add causes D3cold->D0 failure and hard hang
Date: Fri, 18 Dec 2026 02:13:55 -0500
Message-ID: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2OvllOvxJJ9opgQyCOLhKbIKUjTw==
Content-Language: en-ca

Hi Marco,

I can reproduce a similar USB4 hotplug failure on Strix Halo
with a standalone Ethernet adapter. The laptop remained awake
throughout. I have not tested the s2idle hang.

Hardware and software

ASUS ProArt PX13, Ryzen AI Max+ 395
BIOS HN7306EAC.314
Debian 13.8, kernel 7.3.4+deb13-amd64
AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02
Wavlink USB4 10G Ethernet Adapter (0x25f, 0x342)
Marvell 0000:03:00.0 [1d6a:04c0], atlantic

Controlled reproduction

I disconnected the USB-C end of the working adapter, leaving
Ethernet connected, and reconnected it to the same USB-C port
approximately 40 seconds later.

The same USB4 router returned with authorized=1. The PCIe root
port remained in D3cold and the Marvell endpoint was absent
from PCI sysfs.

After 15.2 seconds with no enumeration, an unprivileged process
performed a single four-byte read at offset zero of:

/sys/bus/pci/devices/0000:00:01.1/config

The read returned 22 10 0a 15.

The root port immediately reported D0. The Marvell endpoint
was first observed 0.22 seconds after the read began, with
a 200 ms polling interval. Ethernet carrier and the assigned
IPv4 address were restored within 8.3 seconds.

No PCI rescan, reset, authorization change or power management
configuration change was performed.

On an earlier occurrence, more than four minutes elapsed
between USB4 rediscovery and PCI enumeration. Running

lspci -Dnnvv -s 0000:00:01

immediately preceded the pciehp Card present and Link Up
messages. Consequently, collecting diagnostic information
with lspci may itself mask the problem.

This failure has practical consequences for unattended systems
that depend on USB4 Ethernet connectivity. A routine cable
reconnection can leave the machine without wired access.

Could you please include Strix Halo in the investigation and
consider the awake hotplug failure independently of the
suspend issue?

Is there a proposed patch to test or a specific diagnostic
trace that would help establish where the wake is lost?

Please keep me on Cc, as I am not subscribed to the lists.

Thanks,

--
JC


