Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288726;
	b=UHLf3BXMPIiBjpnJbSsf3Kzo3Q2ccrJni8rNoG4UHv5J/fcwlslP2LHIb2MIYm9YulmK
	 NeBKrb8tG4pGUAAk/qg2ofl8xGIO91KNeRJcXZjs6FJgVqV0ToOKF096xRkxjUWdcwzPr
	 OMLdU1qu6T+GioT7QniTofHxQgA7OwkoXf7YdLKykTlBDDfBsjbWiWNXUAuq9U/ZpKWay
	 xn1Wom85vHhBU9hVIE7gM5K4+6WsdFkErJ2mS40VDIyIRXcXjq3n3flUhcwK17QW3ZHuS
	 1LEcV5mj9M6yqLs4CyaCnAAvelExoqe2a/m2DTfsk9GwdQ7PdzdbC++EEPfZeFFfnqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
	b=mxBC8Yn3Kk8xQhzHS9QQTXMXEpVaTnjlS4+vi3s4sfoLpabsRKDaRmoL2EF1KCI/Aljx
	 2syf7cJXbqT00/9Wk+RoolOeItkMNQoiwLAco4xr7UayYZy6DdcVTunTtmyNDa7hxoDw1
	 Mq+OW/B5G/FsGx+Jg792F6Kz5pjBrXe9prw9Jigo5m05NfCZmd1cIFze1lFPMUntvac3C
	 mJkvRFRM/feWmrVEAIz/1hr8SUeSIyOvo6pOnwMG2uJEGPqT9+OmH2AYbq2iYxhvvOUE0
	 DA66EsiaeVpemwjW4OAfnqS1BevLIJK2jORYu0ZnpUQBWeDm5X11aCNW3tAAvpYBUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D37606A321
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 12:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D37606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkDcV+gz
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so2400502eec.1
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 04:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288726; x=1798893526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=rkDcV+gzIr6GQtJ3A12mvc1azUUQTrmmATIQtyQE/jZn1k3q0LZ6O37kqhAorrJ4bz
         Ugyk4BXwC51pPUDpnNSc0Uhtd1npf9KB6Or7Dr/hogz5x9xERijWa8/Dy78GSpbn2mPa
         YN3LnMrKtCcqTOzN4AYCicgGF0k8SzXw+0EPKlzgTXvH+qTr2dxewld7jgNAs7/FVpsx
         sOyDr1oLe07I8W9boVCFul372cZ7jPbEYBtYIhJJgLRoK4Za8PT3g9lEOLvrzbgFrp9R
         1o6asl8KmwkIHTidmc2Y6QloNAaowQE8Y76jTXb7Q77k1Wl9F4SFOU1QNmZJ389+v/GV
         EsAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288726; x=1798893526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiSshnxgdP/gjyvku8bMyZ5x9VRhZ06jl+qAgUplGC4=;
        b=BsL/QS3Y5sGrhw0kQgt9JAkRjUfbSwMv/QWClvqVmvAUBy9bZsYk2lnn/BrgZGUeXG
         dUkHaFKioxZ4WVqx+K7dlXeoMuFXzkUNtQlSv5UVPw+DuMy0motbqhmiSM+dVF2RTYSo
         HMxWez/T5GX5mXDwlFjaeqOhOy+k7hSqEZQkBnTfNoUhnerX0q1rrfxJ2ld9IA+M32CU
         cNfY/jyo+zv4+HJ0bRrU0RSIqo/S25NIqniHlSLTgs90rSlWnjx0efK540f0nwbp12Yb
         G1+z4DmqYda0Dn+/C6cdB9rsvN3kWW5w4sytj05udxYO5SJPj0sgf1mZDvSFuw7QFqoa
         COig==
X-Gm-Message-State: AB4q+uF4Qhe/NrsAxdRjzn5OCz2mkyMnS0FvS1pIq/0GpuG9j932U6s9
	Wbv+SvHOBmm76VDuI1GYLT881uNlC5E8yTyYzydaiB+Y9uOwuz+ZIGty
X-Gm-Gg: AZFdTZfpiTHu+0K08C77DcaNCE/XX1/CA0kgp4wVyr+im9ZAqgURtdSEVPpEQrpA4cM
	8QzavzqBSRC0O6Cyw9rD7fMBR3uGXGbm2zXgSQqWTJyPOiFRI80hf7elg/agvWstPj3MIZuVNlg
	mM3/37H+HuoMeQlpCnelTxoGB2Uq2QcYY0mLRFBUYoYREYsmpgqClbgr4/moMiJDnb2Xx4NSpoE
	LhaWF0WA95uKQoW1V6+MNQbdIOOGnx6MWMm8TsYD9MnM5Zvc2nFlnOoeEtrCguuGIEuUnDyiQJh
	Gg7QDZ3JPWZdj+y7rXXkRTcfr/n24T7Mj2KxE1gSVOV6f5x3vPO1+BGr+XNu6Tu/iyZPRxJb1Ru
	A4y46nQZa9cfvHm/ZwblSctG+M4lA2BZwgWSLs3Xa7lgEui5L+kNVqTPizP8FknK3w/DQx3EjYe
	BmPEtpFjfCmsrUTbB/yKC8RV/l52AaDmBmJLpajsscNORmf40E3fIaoO4QFf8G70Clm6CtVJOxz
	31YKBSC9cheP/4PkXXpppZ4AvizfT7OmKunmopp3f+X5KNfXRboZGucrujwU5jyTp5MC6lDceZr
	QQzSSC5aBeSLeO32++J+W51fa7Zbf+MKMQeIdIxTO5VjyS3BTsSw8L2nfq/osbWUdDNQO5GQmue
	xhbT4xezWSNvTiIDqxTJuMImrhenWXAsTumMUn84rJtpsR9T1E61TiTtQiyQHkC5ssHQsmwyLN0
	rvP0R+nW+6hvGMMbyPnK0IZw==
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr14860183eec.1.1798288725462;
        Sat, 26 Dec 2026 04:38:45 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.38.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:38:44 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>
Subject: [PATCH v4 0/2] power: supply: Add Qualcomm SMB1351 charger driver
Date: Sat, 26 Dec 2026 19:38:24 +0700
Message-ID: <20261226123826.63923-1-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Vsmart Active 1 (SDM660, PM660) has a second charger, a Qualcomm
SMB1351, next to the one in its PMIC. Nothing controls it in mainline:
when qcom_smbx stops charging, the SMB1351 keeps charging the battery.

Patch 1 adds the binding. Patch 2 adds a driver that keeps the SMB1351
from charging. Parallel charging is left for later.

Tested on the phone with a 7.2 sdm660-mainline kernel [1], plus
backports of the power_supply_desc.init callback and devm_kzalloc_obj():
- With the PM660 input suspended, the battery now discharges. Without
  the driver it charged at about 390 mA.
- After an unplug the charger goes offline in about 2.4 s. After a
  replug it is configured again within about 0.4 s.
- Unbind/bind, module reloads and probing without VBUS work, with no
  kernel warnings.

I used an LLM coding assistant for this series. It found the cause,
wrote the code and the texts, and ran the checks. I chose the design,
did the cable tests and reviewed the result.

[1] https://github.com/sdm660-mainline/linux

Changes in v4:
- Patch 2: fix races between status reads, the retry work and probe
  (Sashiko); read the battery info in an init callback (Sebastian); use
  guard() and devm_kzalloc_obj() (Sebastian, Markus).
- Rebase onto sre/for-next.
- Link to v3: https://lore.kernel.org/r/20261114112155.85068-1-thenguyen1024@gmail.com

Changes in v3:
- Patch 2: set the retry deadline and queue the work under a spinlock
  (Sashiko).
- Drop the Assisted-by tags; the tool use is described above.
- Link to v2: https://lore.kernel.org/r/20261021082841.79147-1-thenguyen1024@gmail.com

Changes in v2:
- Patch 1: drop monitored-battery from properties (Krzysztof) and add
  his Reviewed-by.
- Link to v1: https://lore.kernel.org/r/20261011072135.12757-1-thenguyen1024@gmail.com

Adrian Nguyen (2):
  dt-bindings: power: supply: Add Qualcomm SMB1351 charger
  power: supply: Add Qualcomm SMB1351 charger driver

 .../bindings/power/supply/qcom,smb1351.yaml   |  69 +++
 drivers/power/supply/Kconfig                  |  14 +
 drivers/power/supply/Makefile                 |   1 +
 drivers/power/supply/qcom_smb1351.c           | 476 ++++++++++++++++++
 4 files changed, 560 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
 create mode 100644 drivers/power/supply/qcom_smb1351.c


base-commit: 0573359ca7a313cfe272982d817e128af914aac5
-- 
2.43.0

