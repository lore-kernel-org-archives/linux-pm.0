Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013815;
	b=GF2VgowDM/JkjUL3nXDW/kD9LKMDMGr08Tg3OzrglM7b/0IQ3aHidLQ4mQqnnqF+yFJd
	 q5pRJacu8YLinJT5jtRyvmV8f0Yv7bFCQW49pEDkpCgM1ZON2jbX/x0CPA8w4biuzCHqD
	 /vTRz3w4ZbjtV1P3Es11zEijpP60F4zuJqNQoZGRrradU/6o+ykZhkK4sjXBblYDmSz8r
	 ZbKEmSjySJV2Zq1tD+Zr9LdSMvwI1ATesQ3P55zGbULQtRcMJ9LQzxPyf9rDFOZt2VKrH
	 1oYYAsgopM80s8JxwXbw5ES52FgbQpXTTONkBcgOVxfCqziDk6XmJnxQ2gAxfuWPxYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
	b=itxDOB3yeVOi562rPAy40sjZ0/Fja/HoRgqOGC8PUnCJqug9w/dzrn29+tuNjT/Q2nzi
	 NRDrt9gkNmmlouhN9Ql5HStVIAJ3PxrXkLc3kmVKKxPkY5jVtr1yd8uu5sT+m0+8T19wq
	 HHxAVIE477HBRcSosYE4MetKI2n2d5tdFCCkGVS7oeqCvQnB4i9kwb1+Z4ry7cJjOBXP1
	 TQ5pBmIyBekVsXFB2/P1kBAL5ecOkTU6eTBUlbej14ZPJ3rasZREVLvq73NUj3lhPdnlb
	 O07RamR/bryq3GE2gx8MEYWTa4a0B93FavJPeCGTyhLzK7BF4ZVrn7GIUZDxn3QBesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD5D606A33B
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD5D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1123489f8f.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013813; x=1798618613; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=G3SGJIbtkrMIDG2wXbBm3hiL9CCqyJf9w+4TcOj6TXR+2JvvqnLkj54xig3XSnpe5Z
         ZZ6zDJjxNpNu+oULDNxHQOwCKbb36iSjaRfnxLiErIrnLevk1wanQUY1jjfYkQRceetf
         sW82SNkF8pK92AD9LAc9mUM+ZXCTLMj8LeAylRTYTl4qo8NZ1EtGjuYm6bz4HY68kORr
         whgTWB527VSwUArr0VxXaPxQ1KNKatO2GzBgzeU/rjDIjTpZMMGqsUkv7wPa8tIWc0I+
         gc2ZUIRdOY/bka2lMZyXu1BgzkB0aLy81VIZD4h/RfmuU6CY+uLG0Zxw8OS/oBGcMGbf
         QQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013813; x=1798618613;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=JrIxOa3cIZykzIRaSyqHjMseNYxu4pcgr0L4hMVLAE2JuYPL+/E+acHsG2kmz98aTV
         aFNjCNl74XkQ8zX00/1LqoWULv2iXBx6Xlkf4LhN/CESbxCD3H04T4QFXkgbfdprRhVB
         in7fIP2pUKK82lhZSfRhTA4eFCPIsZHbwl5PELAzo4FTLqoDTz7syeVptDxhwQTec3Aa
         o6gaDCWnW/xCa2CTtBtEYcyOYKSanz12CJ6jvvOFWNQyErv94cs0mqXqbk8zaFP7YKsK
         W3dB2Apf8w2WBp3+NQAFryApP+nGYfdsK92rtCV0cIeeAyah0zIk0gOk8htrfH8meCIg
         cPVg==
X-Forwarded-Encrypted: i=1; AL+hErHhji+Oug4PYpX4mLaWR2hbfBy2m5zEsZLvkh40SP2TNGcSxQusGqmhkibqA6WfxrFHLsWtLIEfHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFb6g1dbjmZzOBz9Z2i9QRAtGPAW4NAnyjNflAlZgq6ZFe+ys1s
	QcW8DeMmZH6WLnwjOWlsnCF4MXAySylyyQ2JkjXOZPiYjQLPDby2NuRC
X-Gm-Gg: AZFdTZeRNDnLHfFUnwR3y/7XtFq8CDZTP/FX6CpF0dDMgsyO2ZgIqdC+G+arOVTlpDq
	CbWpAslBoF+HYczmAgkAVl86f50CC5qDi2PaAxh6A311yUOqFwAjmVvHQ/NGqdHZTMBCZHX4hd7
	WN2nRXn+6WWWeu9sXYZQWiqCmxxQ9zZaiYDfSs8O2s0oE44Ggv0d4xSKuWqfujdfPDQJS3EwZj4
	T1MtIQr3CtxUMGJbaWwVXnyAqWOCTxqzNQen/5qewX1M3KxzG3rMh78n/oeNDKzpxxryAuLlSYG
	QMQDFPBK32EIx4JE3fzPuthWWpRPUmhYflgirI62R02xprgsj1kbAudncWgWKpa3HqoWA2WW6+o
	UNoCOa2eibblywc52WQc/XJpV3XE3wXiPSMUxVV6AuGeHIR/lQ+f1HSKpx9XnYr0R1rL86Slp//
	ynFZuF56NQb43CsZjwMGm7Wq/RH9WcaKXyLQ52SHgVDP6PN8GzXg3FROmaj9wIPemPO98hl+Ep8
	P47Yz9uSmJ/YQ40ImM91CDHkJmPCXNq9Te1UfBwcVPbdk5HCBfg3/DWSo4J8V8o21omVuJHtFbI
	uC50oirk/Wipq44u6I60xhKH+T9MEsJvGjl46RsujX1hKWY+k9WU0IaY+PX8xCB3XiQwCloCi33
	M2Ll2pjQdvpgILI7kiK1L1eN7KYp7hVg4oREQk7jy6Xw1B2w7L9eE0b/6ztoaYastlK93egrUoQ
	ZMB3BoFwG5oR+NGKKEWXzGlQeWcia1+dTXWokJgT0VuCbs9iR8Cx8AVTEypGC6DWS7zg==
X-Received: by 2002:a05:6000:3cf:b0:4f1:497b:82f7 with SMTP id ffacd0b85a97d-4f1497b87admr621279f8f.33.1798013813085;
        Wed, 23 Dec 2026 00:16:53 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:52 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add OPLUS OTG VBUS quirk support
Date: Wed, 23 Dec 2026 09:16:52 +0100
Message-ID: <179801381206.356402.17576132083309258900@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Rebased on linux-next next-20261221.

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
