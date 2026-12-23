Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026578;
	b=FZMJGq4mHTiFIORQ/6v2jcOYijQO7n3dqVX5COhOk4TgN92OaMRzACnE7Z4BMDjedT1F
	 z/jSkyubNj6LjuJrY4vLyGoOcE5jGaT9/QdIM8cHlYj/tiJdTemJaLwEkFIq8dbf4Klf1
	 xJTi4iGyLqwp8rlgQkzc9bdegicMdbiPiF5h6H3w374+LoZNm8G0kleNThis0edxsPQLG
	 +/5yOkIGTmVj3e2yuwNQ4Py9A5ySTHZilMjZ1Tqwov9yJvU8/Pqq1Ivv6SVaPSuznTLqf
	 V2rDWQ0GcWGIAzx6uhipG42IIG9XcXjeBn7XZoni/IfRGwX52yJNE2OBoaF0eS/QeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
	b=4h1cc4GJ9wA/MDepTBvw3azM5+4VOa2XE9taa2amNU35BXRmKh0W/NC+lV1uKDBwDzwn
	 jQcC/xHoG6DlKUsa3udXu7gBYqTTpRIKiEgxqazlmyC+qtVMTuZwZ0CxwxruXoutgtnfQ
	 ZOLxanbEUYsrId8ZaeGicu9jNSyjwK2aDvdNkcCPJ8qwOQ4uG3lejEmMx/2i9H7o7o7Wi
	 J6ZkfPZq2HuqbJGA+jKoZxT3SD0j10dO7LBP8cvcPLfCdR73dC+WX3YGoIqRpJGB0cWVE
	 xotJEryYlhhXQHMs03cJ34mlig2hG85EgugMpiATw1F701DHnu85wlkT2zL7B5GiWDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9C1606A336
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9C1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1082581f8f.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 03:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026576; x=1798631376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=Ebe5OjzMr8w/GQPyqOMteYB27Ii2i32ATA+07smSHMbCPQ7NRLKZbzi1SUOUJW1GAL
         unAZRl5DAmR6eCpCds5iB3CB7EdYmzmoVU9HY7G05ClEh9ybViZw+mshbqyoR+zepUbv
         EcIQgDp8PiAk2bfqA7Fu82nHbU+sta3J9nSXhh7nHdIHqyABwKQG1iAadKSPFezOsoGk
         lpKve9ILsr6/Vu6a6du2X9PsppnQIDZ5EgZaO5e9X69sngcvXjPjq9eIh0uGatO1h3ni
         moKOxjD17lUWNc+3gmdfAl+MUZcxaUb6AQpY1UbyW4FOB3+dzHpspz0UyawqK29iotTC
         D+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026576; x=1798631376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=1/qY1esocccUGq+hSMD46Nj5Q9NY3eftxUiwv4Jbzi35KeUARm6Qs2ktT4AtwLfBv3
         vQWYbWyLpeRXf5zdSfaUfFE7tIB3rXcHmv38FTe7YpFRNXwqbqVR/MEt1t+MXCGodz84
         1yP/zrcU9T+uv0FsQMwe2FhvTSRZB9nTk+KzpY2Kpdj0XCiBQFC6P2ZdPsjNSGZhWx4E
         kcJlkMWnGZlMc0VdmAn4HpGBIbO0Ak78g0UMrRP2AOPbG/CKrnu5Kix0xo65+X4FJqoz
         lMY3zurVNFMs33CHOg3eycrByJnSORQQPqSRkKWOvzCoym1ujhOpgPM7+ax/yUNeTIKQ
         cqCw==
X-Forwarded-Encrypted: i=1; AL+hErG/+8rGU1JxskJOdKYAII1XkYyGke5Ui0HRQC9C7uHpoDJq5bh5J9LMnsR90krWwKKbRIe6MoPjDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFspwMwP7XMNFImbbOoEPE76l2OX64rvvfEYVr9A8zklmWSpkqP
	rLFtIG8WzR6PrsAocQ1QmC5k34Nz210C48w/fhq2xpl5lnGxLd5+y5nz
X-Gm-Gg: AZFdTZd+7K++dru2JizkQVB0OcgSWwnlWbDKHVCJgJIb8S+M9VJfFcTLrINdixWm43Z
	uB0XNn2bGgAUzFK5E4ZRpoMgj1cZnEPhx6dILzJOXPdC6PqmJq54aZL3as7FO9Ln94yT56pXM0L
	qI4OOPE+5wR7X2sKOcXFJ4uxMxZFyGPlRaHrg1beS/o0wrALR37B4dbTSUxP3lqhO8Nxe3iMOk+
	qRrrWPQxs1bSkMiGn/POwaghhI7PHTsuBqzmL4GjvXsa7LyCP2dVxNxgRcex/wfKFzGPXQEyN6T
	d6N8lFKmu/RMcui9wkK9TR1ccx6K+B7lir+kjOzkHcB5GKeLLTZmT0E4HVNSc+c4v6esSjYzFpF
	RsuphHuweprJCLlGeoqLt9Q3nFCjYA2AVn5GKVRFTrrNbyG9Xr+Svp5ObfzSgu/tDut/aJTbixt
	g6UExGT3LmPqG9G81qTRWsujjI5oz0UPc6HB0TQBgt8Wbn6UjG32VzsQSqY83yVFhQQxvLx2Vbw
	wNcyo9wmRc2bI0OQid22NG/aR8Csv0R74TUb0ciqhPbaewO4ZKjrIihjw0nWKlbTjnnMRVqYyDN
	D7kYTMwYRkdzhQrotRN6oxLudcdLQLFr++lhWH0BCtWotBw+UNMx4LNGjbg5igTRHW6u9c0PeGZ
	HDxc/R3FLrGnaWYVp0ZU=
X-Received: by 2002:a05:6000:a92:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4f00af241damr7288030f8f.10.1798026576380;
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm10881871f8f.13.2026.12.23.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Wed, 23 Dec 2026 13:49:24 +0200
Message-ID: <cover.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The UCSI connector work and the delayed partner tasks can program the
Type-C switches, muxes and retimers. Both run on workqueues that are not
frozen, so when they are queued right before suspend they can run after
the I2C controller of such a device was suspended. Mingxuan Guo saw this
kind of access on SM8475 with an FSA4480 [1], and suggested freezable
workqueues.

- Patch 1 lets ucsi_unregister_port() finish while the workqueue is
  frozen.
- Patch 2 makes both workqueues freezable.

ucsi->work and ucsi->resume_work, and the work of the DisplayPort and
Thunderbolt altmode drivers, still run on workqueues that are not
frozen.

The series applies on top of the pmic_glink series [2], which holds back
the notifications that arrive during suspend.

Tested on OnePlus Pad 3 (SM8750, s2idle only) on a 7.4-rc6 based tree
with [2] and debug hooks that queue the work right before the devices are
suspended, 2x each:
- Connector work and partner tasks: without the series they run while
  the devices are being suspended, with it only after resume.
- Unregistering and registering the connectors at that point: without
  patch 1 (but with patch 2) it is stuck until the hook gives up after
  8 s, with it the unregister takes 12-19 ms.
- ucsi_suspend() and ucsi_resume() with connector work pending: before,
  later connector changes were ignored, now they are handled.
- Unplugging and plugging in the cable during suspend: the system woke
  up and the partner and the charger state were right.

I could not reproduce the I2C access itself; this device did not show it.
ucsi_glink does not call ucsi_suspend(), so that part only ran from the
debug hook and not on a system that uses ucsi_acpi. The runs with this
series were repeated with the code as posted; there the cable was plugged
in during suspend only once. The ones without it used an earlier version.

AI assistants (Claude and Gemini) helped with the analysis, patches and
descriptions.

[1] https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
[2] https://lore.kernel.org/all/cover.1798025833.git.tvlad744@gmail.com/

Vladyslav Tymoshchuk (2):
  usb: typec: ucsi: Free the canceled partner tasks on unregister
  usb: typec: ucsi: Do not run connector work during system suspend

 drivers/usb/typec/ucsi/ucsi.c | 30 +++++++++++-------------------
 1 file changed, 11 insertions(+), 19 deletions(-)

-- 
2.43.0

