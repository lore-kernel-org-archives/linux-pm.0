Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949064;
	b=UvzJeQZ+cHYdtOwh3ceJtyhBHPS4G+t8UXC6d35CshJSO0KE9ttxTvCh+xklj5MjiJv7
	 FAWEksehfyvrIt3PLtiMfvqW5NS32oPl64LstkM2N4SHJLMKla7zOPAoevt8KcwTOkXS4
	 T3b0JxIW549vfg6mFUoyNNl7vznKZEaGsP8smrqCIQe9tdda7aW0GDGDZ83Y16cSETZ1T
	 cLI2ap74LtPUb27j5oqH2omDoziudmRPmLA0ToGb8SD4ItptmIdh+RHG3SeNhfgfsdpad
	 INcpNbxlYWOz/1eXZZKYECAqWf7VJ5NHF1G8znzGfM0Wh7SLvJUIkEVQ8VsEi+r3hhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1i93gkgjYauju1qeP9FhzEnfw1h986/uG55JWVf/F7o=;
	b=L1i6T6BqWE1jaLJSTgtlgRSaH+RlXSED/8WWNGV8l5tjDFuPrIK/bPC36cToJFgP3gG6
	 W2LP0+nDMQtKgbJHZ3B1ecEinaGQ68uvaC60N11PjwhVb66oN9O29sxvjDIvJ5TyyDB78
	 kTwBz3SR43eHzTdHMqRSFArvom6DeVbT+swfhmvWNGclkvU4rWornfnpEKj7Zr3akyePE
	 wcjAvq+NHel8nDBFTQDuJZz7L70JwLpIv3WBRNGqrGz7Df6jr6DyLpEvpiaKxjaHN9vmt
	 CyqQ2xx5EL2F2ifqPLTBTs5vfQDXKYTI8frbUPpQaycPt098Rq2xC97Q9q8bOom46JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyX2h7dB;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EEA606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 00:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyX2h7dB
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so261210e87.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949062; x=1797553862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1i93gkgjYauju1qeP9FhzEnfw1h986/uG55JWVf/F7o=;
        b=DyX2h7dBv0kaqcDxwlld5aeTW7vR5GcNzXD7t5AJp0wysP16LWs8IRnPIuWm7BoKbN
         wgje+u84182g1xLmHvDbwE4NKwHCDJPDjUIdXnmqNDUZr0WA8gFFFyyvImWYR+Zgw7v6
         bHrleWtRn0bIFJx0K+n+1B4WbEVYpgG/7zGJey01hFplVkcX1DCb9C43uVeiU1/dKYVW
         NRTpYBnvxl5RcXGoD1CvNt7LL2j57sW92AfGHoXEDuJaVplbaDMEQPV4rzp8UImr8FaH
         n1c24RtUktR5GS3odbYs/KorwnrugaeR4U9zdmWW+M6y4vSezwaEjNdemiXQzXqpsK9R
         ZGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949062; x=1797553862;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1i93gkgjYauju1qeP9FhzEnfw1h986/uG55JWVf/F7o=;
        b=X/xQ/EQhVFITwwBnmatzt32CBi4B4nsKU7HLEU2oZvC51xeCjpWTEIZDFIkPNrBeEL
         ryU64oqmcCmnhnLTTovVoAOWokjlISqMOywVzxpGxRp6daJ4gsvqg9flrcsJYvtrEicn
         TZUgXMPIC6YQtLzt3wtz524uq4cJJSzRYIu4zfV30v6jVulgpRclwVcADRSCBVPzqeFM
         3db4QPG2rBukzn62eW1pSa4jkMuq8QUkYdT6ioF7jOYoQrljaclyM1feXeYB7j8HAt71
         FLKyLIY112W5BbmOWOiPjyzPcipVR2FM9kwCFbinHM5hfAjUcqZRxIq+46/fD5E3Oeed
         3EpA==
X-Forwarded-Encrypted: i=1; AL+hErFr3o91aaUptoA3r6rq+DngvsAIQ1eHsDs9Q53DSWemZm297Mu/fqAUGabimVuZ1d80NH+td0+/YQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEi/C6aLLq1iIRth4of1SBed8un7RaEXlsqG58iMc2NLrsHak3L
	1hZvRl2sJRsAH4HhuYy/kwRzEmlqHkns68jfSFYM63/mY4GHQ1eqWId7L31C6rw/
X-Gm-Gg: AZFdTZd0EQRpEkrZ0DGpGqyG/6y6vmDplu1W69azQJ+WcmNwoE5gzqAtbotPiXhn5U1
	l9pHdE/ZfetyrfpEiFKVAzkXXp6niMMquz/VtwZMoPOyYsGW7LigwTEoeuafVGvZLLZvqlrxBd1
	5jaYTNqe3rRqwl2sMNPXjI2/jPa23QTCto3R85Y3Uecn66E9oVNAOqyFPzv+gkEof0IESYGmRos
	Cu8P/guTMeoA5lhiidcbp9yaTfp7NQAeaJU03Odr0btkQiMEo48ZyYzLskye9u5nR8aMDePKCGJ
	uMx4iiModHllfo0/Dmfx9LXPS62v6LivuNNZTnvHaNGnkWqUzbNk8rEKsxoK1eQftdY0YLNOxqh
	pRnPe2dJOHfws6u+qdntif/HemZCCjIxbNLCJgtTK8ZDTeU2jHS56nsPJOY8A8di1dAulV2oUzX
	ZxKtLIYh3250GuaytQRUdmcgsGllFFv+YMRniDAY1q1yCmzFPPObKVmycjFGKOaRhfTk2XiElv7
	ctb7HNSgrs+5vhhjb8YXE/OmABU9uEleMz7J6alWc3KwHrN46QGK2Dr0lSozkXVl86qf1acB9ja
	OhB0BzUTQeSqezR0k9K6qSFLHTgyQtcxYc1As7Q9igS8n4sdQBWmC0bxvRcd3/BrHiCExKSQ/qK
	Qx1LHs6t+RoxRRQ1dYd9ZREce7hPZNGvMZTe4Lu/VxmSDcawbqievMjNrixZ0jsnoBfdUv2koUS
	pZnQPTrs7EqMZk4gV/zl99Bt/MTRNQ+otS
X-Received: by 2002:ac2:568b:0:b0:5c3:3aba:ef1f with SMTP id 2adb3069b0e04-5c5055a7119mr138437e87.48.1796949062208;
        Thu, 10 Dec 2026 16:31:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a674e1sm199148e87.81.2026.12.10.16.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:31:01 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: qcom_smbx: APSD reruns keep the charger type detection from finishing
Date: Fri, 11 Dec 2026 02:30:57 +0200
Message-ID: <20261211003057.668785-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi,

On a PM660 (Xiaomi Mi 9 SE, SDM712) connected to a PC, qcom_smbx can
rerun APSD every 1.3 s indefinitely: usb_type returns -EAGAIN and the
input current limit is never set from the charger type.

When smb_status_change_work() finds APSD not done (three reads 100 ms
apart), it sets APSD_RERUN_BIT and schedules itself again a second
later, rerunning each time. A rerun starts the detection over, and on a
PC port the detection takes about 1.4 s, longer than the 1.3 s between
two reruns. So once the work runs while a detection is under way, the
detection never finishes. I logged one rerun every 1.34 s with
APSD_STATUS at 0x00, and usb_type still returned -EAGAIN 20 minutes
after boot.

I hit it while testing David's PM660 Type-C RFC [1]. TCPM's port reset
at registration opens CC for about a second, the PM660 starts its
detection over when CC comes back (APSD_START_ON_CC is set here), and
in my setup the charger probed in that window: it takes the Type-C
port's power supply as its supplier, so it probes after the port. Any
run of the status work during a detection should do the same.

Rerunning APSD only once per plug-in (a flag cleared when the work
finds USB offline), and after that only waiting for it, fixed it here:
the detection finished 1.4 s after the single rerun, with SDP and
500 mA.

The kernel was not vanilla: 7.3.7 from the sdm670-mainline tree with
David's RFC, my board DT and local qcom_smbx changes, tainted only by
the separately built Type-C module. The status work is unchanged in
power-supply for-next.

[1] https://lore.kernel.org/all/20260926-typec-v1-0-31adc19f32c6@ixit.cz/

Thanks,
Andrey
