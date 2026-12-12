Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088611;
	b=NQbhJfqsXmNkQG1lPM66yKp/CnFPzSGe9sWQWTbvJa5lwhXEZIL66zPnjOvzYMzXHtm1
	 T13Y/Im0WRmhNDSA+HDv++qT0rcyvlFk3Pfq1wb6KaxmpY8Oo7VSogrLLPyL9sCKmo5r+
	 F1y06UOX+2vQawMeJ6NgJWc6uu9uSu97cp5Oo8T8cYB5is+mfvEVGUuMkE7cNfBHHj/5f
	 4y8O+Mj2G9D7p1ehjg9YJM1RIQPLBxdC/keLJLdw15T2k5mCfxRVz8p+OtG7fBSPOU4da
	 ORGFIIYQotp4ta7kZ4AF6RqkmCq6unXWRYyjlHRaJIMQKq1qfbBVjSABtMDcQoKWF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LlX7pa12u0A1nIHSufey1rcjR2O4dHXjpiFNh7FXOhs=;
	b=0yjRx0vX0wsUwp8tjiAwn8FgspKty9XQMGt1q7XyeZxSYB1YwlCLSJNa6Vx3mc+XZDyW
	 22KYkkdZyAmT+2dpIaylgqp6J17s/WawOTSnzuMgZufWsyDeEWLLO633VrAbTg3NQwRCD
	 ccmYsmd+arpWyrcITbAiv+aNY5jevqwXec1aP5/qYmV4Fub/GRzen33X1UKmfjzA+Oh6N
	 YblEM5Y7VueW3cs6kO0ZxrFkPQ4tCaCq/xOf52us10EpKaT1AxkCCRsl5Ispd7VW7Gsmp
	 lYTt1fa+Jct6k3Pc991cTdo7asD60L5Unfbj/76hEAKVC0oBB15rXYNon+cUYm449Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuaFmUVI;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C534606A327
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 15:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C534606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuaFmUVI
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so2934287eec.0
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 07:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088610; x=1797693410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LlX7pa12u0A1nIHSufey1rcjR2O4dHXjpiFNh7FXOhs=;
        b=cuaFmUVItR6aTLQA5BvTYCvn1dZyzr/fASlxxOaTHxEgtOIQbEFHzjo39/gxH9n6OR
         vnJuhBz/ltqsePZ4/Rkf9BXVqakO+3mRhMbAr42iffsL0X+rkWF4X5U8xlDti7vFoSRP
         PXZ6Y6Hl+7uzl144Mfg+GzSk3ggezi2qaIytuI780Lc9W4b7BE8iNHKy0cJhqZZKVIAD
         RkwYlDbZy638JxVoLVirB5pSfVXlnMSQf1zNet7VH2/5XTtc64zYgHFG6fRp3l/75neN
         qCLl4LGPUS03yDuZCg8paibl+p3eb9+LNXjzHOlqqgJX48tkwdh0G+cyN02amPmonqoR
         4uSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088610; x=1797693410;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlX7pa12u0A1nIHSufey1rcjR2O4dHXjpiFNh7FXOhs=;
        b=KDQj8/iube67KEBltNy/3hZxHgxdRwhGiIQ1jyrhTd109s3ZCatyGFKUBahcDnyE2l
         RQmrRzL8SHong9aCfRdapATYoD7ecsxhrM8T0uS6Tt1du5L26bHvBH9gJDEunlgmqPrU
         p8Brdi7SpzofLEaRIbs/58m8escUx8WRteAUaGwH88xx/oZYNTr6XfuBJCL8WaToTeZS
         Hu7ZmsT47C83+pwQegpjU1GDRraxtOyA4JFuJQQqo1HMl1swPrXSE1/MjwzNUEp4I6TN
         6pE7mHSScgTNaVOs1CMPHrlOvxbiyH9rXCFzN+SVJqQtWAJQihotYosVD6NZ15XWU3GW
         Yxyg==
X-Forwarded-Encrypted: i=1; AL+hErE8kzCAWkk9u+X+xR2tUUMowx46gB5QGVKbqLpYAAiW6/ik2ZMysL08kuYh5E0hlIOXBSB1j8fjcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIyBHaE72Xcuddr9WF2z7uy4qdKyjQQGUC0o1HqDr1VoUhXI5W
	umStV1NoyFLxXIH6LZy75Cbn821Lma+uoAcp50WjSitCygyVwv0gkJDI
X-Gm-Gg: AZFdTZdEKfysfxCea+519oc+KK4w6EAb7hg10o4ftjZOiZDWaUAlgSGOK9cnXLqrTFQ
	5eCb9u7L1fjfABGYbxuzhk8qJ6HZbcjsPYfHcuL+z6oYwhG6rg5B5T0MIUmVtONegWVKHQYOEgG
	gKw76I3WpYcJFM8ArfBu7bnvV4vtPtCdMu/dV9UlaXaHm1FCogxL2KcF+wdD03TNG73SV4CuT2m
	nL0XGm9TeFNRru2HNxYFXZeMb5XpJron4cZhcry/EyFaN+TqrAASnjZB1LPM0SVXg2gbv/14iqh
	itsTrLE6hNsCqb2EIRync4gmhvDVUdM5nVR6x/mdKkRoIhhq0AHrsId93vUG89kz5/fV3gR+NXL
	hfGuppZXnaq79olxC0YbVPBt+w1xI+BvRQkfdWBCOEjBLQVJSysmOZgKDUEBcEkLYVZSOo60+kQ
	4IiIJqrmKrQeglYIfnwuIggXoxemk05f6Wy82TtN5iiMwPJWdgwlZH8om1KLmJtV+DHMhoAPO1g
	aNVoBb1TwW0Ara0tGJQTQ8cVV9CfwA+yFdtJvssuTqH009n8SvHOysFmgn5fdHeFHRfOR97nJKe
	BADv23yqcvLbTdI8A4wgMGDPGo+auwwBt0s5G1eo6YlAEoFxJlt+SbTRX7LztkEoT8HqNzI1kDQ
	=
X-Received: by 2002:a05:7301:9c81:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-389fc804e6fmr1289646eec.4.1797088609766;
        Sat, 12 Dec 2026 07:16:49 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm6651953c88.15.2026.12.12.07.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:16:49 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Nicolas Frattaroli <frattaroli.nicolas@gmail.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	Tharit Tangkijwanichakul <tharitt97@gmail.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linux-media@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 00/18] media: verisilicon: Recover the Rockchip VPUs from faults and timeouts
Date: Sat, 12 Dec 2026 15:16:23 +0000
Message-ID: <20261212151628.1787029-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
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

Hi Arun,

I ran the series for AV1 decoding on an RK3588 laptop (YourLand
CodeBook). It recovers from the error interrupts I could provoke, and
an earlier hard hang no longer shows up in my runs, but a crash
remains, reproducible with one aom vector run a few times in a row.
No Tested-by yet because of that.

Base: v7.4-rc6 (292ac9b693fa) plus the board's DT, with
drivers/media/platform/verisilicon/ taken whole from media next
(fe39b5f05004), the two AV1 defines of 7ced84a1887b ("media:
v4l2-ctrls: validate AV1 reference frame index"; header only, without
its validation), then all 18 patches, which apply. iommu/ and
pmdomain/ as in v7.4-rc6. CONFIG_VSI_IOMMU=m, so the AV1 core is
behind its IOMMU. Userspace: FFmpeg with the v4l2request hwaccel of
PR #20847 [1] (e429847), GStreamer 1.28.9 (v4l2slav1dec), fluster
8a66047, one vector per call:
  fluster.py run -j1 -d FFmpeg-AV1-V4L2REQUEST \
          -ts AV1-TEST-VECTORS -tv <vector>

- Without the series, IOMMU on: a hard hang on 00000527.ivf
  (CHROMIUM-8bit-AV1-TEST-VECTORS) with FFmpeg, with v7.4-rc6's
  driver on its first decode, with next's driver alone on its third
  in a row. The screen goes dark, the network is gone, nothing in the
  kernel log. With the series that vector ran six times with FFmpeg
  (and as often with GStreamer), failing each time without a hang. I
  can't say which patches make the difference.
- With the series, two full runs of AV1-TEST-VECTORS (242) and the two
  CHROMIUM AV1 suites, FFmpeg and GStreamer, finish, identical vector
  by vector, with no kernel message. AV1-TEST-VECTORS: 198/242 with
  FFmpeg, 204/242 with GStreamer. A dev_info() I added in
  hantro_irq_reset() counted 36 error resets in one pass (22 with
  FFmpeg, 14 with GStreamer), all in the aom suite. As a data point,
  stock v7.4-rc6 without the IOMMU (CONFIG_VSI_IOMMU unset) gave 205
  with GStreamer; the one difference is
  av1-1-b8-16-intra_only-intrabc-extreme-dv, which passed there.
- The remaining crash: av1-1-b8-16-intra_only-intrabc-extreme-dv
  (1080p, two frames) with FFmpeg, a few times in a row. Each decode
  ends with an error reset or a watchdog timeout (Fail, an MD5
  mismatch) until one brings the machine down as it starts: the
  second in a row each of the three times after I had reloaded
  hantro_vpu (rmmod/insmod, to add the dev_info() below), the fourth
  in a row once on the module loaded at boot, without a reload. A
  single run, or a different vector after it (as in the full runs),
  hasn't crashed. Stock v7.4-rc6 without the IOMMU gave two watchdog
  timeouts on that vector and no crash; I haven't run the series
  without the IOMMU.

On a serial console, one of the crashes after a reload is memory
corruption at the error interrupt of the second decode: the
dev_info() there (mine, in hantro_irq_reset(), printed only when the
reset is queued) has already lost its device prefix, before the reset
work runs. Trimmed, no timestamps:

  HUNT: start FFmpeg ... intrabc-extreme-dv
  hantro_watchdog:170: frame processing timed out!
  hantro-vpu fdc70000.video-codec: TEST: error interrupt, core reset queued
  HUNT: end FFmpeg ... intrabc-extreme-dv Fail
  HUNT: start FFmpeg ... intrabc-extreme-dv
   TEST: error interrupt, core reset queued
                         @q  <garbage>
  get_swap_device: Bad swap file entry bfffe0000000
  Unable to handle kernel paging request at virtual address 0000000047868c38
  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  Internal error: Oops: 0000000096000004 [#1]  SMP
  Modules linked in: ... vsi_iommu ... [last unloaded: hantro_vpu]
  CPU: 4 UID: 0 PID: 121 Comm: sugov:4 Not tainted 7.4.0-rc6-cb-av1+ #1 PREEMPT(full)
  pc : _set_opp_bw.part.0+0x30/0xd0
  Internal error: Oops: 0000000096000004 [#2]  SMP
  Unable to handle kernel paging request at virtual address ffffbf605fe7fea0
    ESR = 0x96000047: level 3 translation fault, WnR = 1
    swapper pgtable: [ffffbf605fe7fea0] pgd=0, p4d=100000002ad3a003,
      pud=100000002ad3b003, pmd=100000002ad3f003, pte=0000000000000000
  CPU: 6 UID: 0 PID: 0 Comm: swapper/6 Tainted: G      D             7.4.0-rc6-cb-av1+ #1 PREEMPT(full)
  pc : _find_first_bit+0x1c/0x44
   wake_up_process+0x18/0x24
   process_timeout+0x14/0x20
   call_timer_fn.isra.0+0x24/0x80
   ...
  Kernel panic - not syncing: Oops: Fatal exception in interrupt
  SMP: failed to stop secondary CPUs 4-5,7
  Kernel Offset: 0x3f5fde7b0000 from 0xffff800080000000

The crash without a reload printed nothing on the console after the
decode started. An earlier crash, in a run of the failing aom vectors
one by one (after a reload too), logged the second error interrupt
0.4 ms after the first reset was queued, just before it.

My guess, and it's only that: after a reset the core's DMA isn't
always translated (the IOMMU shares the core's resets; the unpark
doesn't restore it?), so a later decode writes IOVAs as physical
addresses. The faults fit: corrupted pointers in OPP and timer data,
a zeroed kernel PTE, a bad swap entry. The full log is below; I can
run a debug patch or a v5 on this board.

The cover letter says 218/242 for AV1 fluster: was that GStreamer or
FFmpeg?

Tested: module reloads of hantro_vpu (rmmod/insmod) with the series,
no oops. Not tested: the VEPU121 encoder parts, suspend,
unbind/rebind through sysfs.

[1] https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/20847

Thanks,
Weihong

---
Full console log of the crash above (brcmf Wi-Fi noise removed):

[ 2285.188234] HUNT: console repro starts
[ 2285.277540] HUNT: start FFmpeg-AV1-V4L2REQUEST av1-1-b8-16-intra_only-intrabc-extreme-dv
[ 2288.649593] hantro_watchdog:170: frame processing timed out!
[ 2288.650525] hantro-vpu fdc70000.video-codec: TEST: error interrupt, core reset queued
[ 2288.880002] HUNT: end FFmpeg-AV1-V4L2REQUEST av1-1-b8-16-intra_only-intrabc-extreme-dv Fail
[ 2288.968269] HUNT: start FFmpeg-AV1-V4L2REQUEST av1-1-b8-16-intra_only-intrabc-extreme-dv
[ 2290.023195]  TEST: error interrupt, core reset queued
[ 2290.023195]                        @q  �� 
[ 2290.024797] get_swap_device: Bad swap file entry bfffe0000000
[ 2290.029495] Unable to handle kernel paging request at virtual address 0000000047868c38
[ 2290.029499] Mem abort info:
[ 2290.029500]   ESR = 0x0000000096000004
[ 2290.029501]   EC = 0x25: DABT (current EL), IL = 32 bits
[ 2290.029504]   SET = 0, FnV = 0
[ 2290.029506]   EA = 0, S1PTW = 0
[ 2290.029507]   FSC = 0x04: level 0 translation fault
[ 2290.029508] Data abort info:
[ 2290.029508] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
[ 2290.029509]   ISV = 0, ISS = 0x00000004, ISS2 = 0x00000000
[ 2290.029511] Mem abort info:
[ 2290.029512]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
[ 2290.029512]   ESR = 0x0000000096000004
[ 2290.029514]   EC = 0x25: DABT (current EL), IL = 32 bits
[ 2290.029514]   GCS = 0, Overlay = 0, DirtyBit = 0
[ 2290.029516]   SET = 0, FnV = 0
[ 2290.029517]   EA = 0, S1PTW = 0
[ 2290.029516] user pgtable: 4k pages, 48-bit VAs, pgdp=000000010d9f4000
[ 2290.029518]   FSC = 0x04: level 0 translation fault
[ 2290.029520] Data abort info:
[ 2290.029520] [0000000047868c38] pgd=0000000000000000
[ 2290.029520]   ISV = 0, ISS = 0x00000004, ISS2 = 0x00000000
[ 2290.029522]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
[ 2290.029522] , p4d=0000000000000000
[ 2290.029523]   GCS = 0, Overlay = 0, DirtyBit = 0
[ 2290.029524] 
[ 2290.029525] user pgtable: 4k pages, 48-bit VAs, pgdp=000000010d9f4000
[ 2290.029527] Internal error: Oops: 0000000096000004 [#1]  SMP
[ 2290.029527] [0000000000000000] pgd=0000000000000000, p4d=0000000000000000
[ 2290.029530] Modules linked in:
[ 2290.029530] 
[ 2290.029607] CPU: 4 UID: 0 PID: 121 Comm: sugov:4 Not tainted 7.4.0-rc6-cb-av1+ #1 PREEMPT(full) 
[ 2290.029612] Hardware name: yourland YourLand CodeBook/YourLand CodeBook, BIOS 2027.01-rc4-gfc1679cee0e5 01/01/2027
[ 2290.029614] pstate: 60400009 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[ 2290.029618] pc : _set_opp_bw.part.0+0x30/0xd0
[ 2290.029625] lr : _set_opp+0x1a0/0x5c0
[ 2290.029629] sp : ffff80008137bc70
[ 2290.029630] x29: ffff80008137bc70 x28: 0000000000000000 x27: 0000000000000000
[ 2290.029634] x26: 0000000000000000 x25: ffff0001021f37a8 x24: 00e800010995af0b
[ 2290.029637] x23: 00e8000109959f0b x22: 00e8000109959f0b x21: 0000000047868c00
[ 2290.029641] x20: ffff0004fdecbf90 x19: 0000000000000000 x18: 000002151ef86b4a
[ 2290.029644] x17: 0000000000000000 x16: 0000000000000000 x15: 0000000000000215
[ 2290.029648] x14: 000000000000003a x13: 0000000000000000 x12: 000000000000001d
[ 2290.029651] x11: 0000000000000028 x10: 000000001afa09c3 x9 : 00ffffffffffffff
[ 2290.029654] x8 : 0000000000000015 x7 : ffffbf605ff3b590 x6 : ffffbf605ffcac08
[ 2290.029657] x5 : 0000000000000001 x4 : ffff0001027b0000 x3 : 0000000000000000
[ 2290.029661] x2 : 00e8000109959f0b x1 : 0000000047868c00 x0 : ffff0004fdecbf90
[ 2290.029664] Call trace:
[ 2290.029666]  _set_opp_bw.part.0+0x30/0xd0 (P)
[ 2290.029671]  _set_opp+0x1a0/0x5c0
[ 2290.029674]  dev_pm_opp_set_rate+0x134/0x2c4
[ 2290.029678]  set_target+0x30/0x40
[ 2290.029682]  __cpufreq_driver_target+0x220/0x318
[ 2290.029688]  sugov_work+0x4c/0x70
[ 2290.029694]  kthread_worker_fn+0x180/0x194
[ 2290.029699]  kthread+0x110/0x138
[ 2290.029703]  ret_from_fork+0x10/0x20
[ 2290.029709] Code: a9025bf5 aa0203f6 aa0103f5 1400000e (f9401ea0) 
[ 2290.029712] ---[ end trace 0000000000000000 ]---
[ 2290.029714] Internal error: Oops: 0000000096000004 [#2]  SMP
[ 2290.029723] Unable to handle kernel paging request at virtual address ffffbf605fe7fea0
[ 2290.029724]  panel_edp
[ 2290.029725]  reset_gpio snd_soc_audio_graph_card
[ 2290.029726] Mem abort info:
[ 2290.029727]  snd_soc_simple_card_utils
[ 2290.029727]   ESR = 0x0000000096000047
[ 2290.029728]  phy_rockchip_usbdp phy_rockchip_samsung_hdptx
[ 2290.029729]   EC = 0x25: DABT (current EL), IL = 32 bits
[ 2290.029730]  aux_bridge phy_rockchip_naneng_combphy
[ 2290.029731]   SET = 0, FnV = 0
[ 2290.029732]  snd_soc_rockchip_i2s_tdm snd_soc_es8326
[ 2290.029733]   EA = 0, S1PTW = 0
[ 2290.029734]  snd_soc_core fusb302 snd_pcm_dmaengine
[ 2290.029735]   FSC = 0x07: level 3 translation fault
[ 2290.029736]  aux_hpd_bridge
[ 2290.029737] Data abort info:
[ 2290.029737]  snd_pcm tcpm
[ 2290.029738]   ISV = 0, ISS = 0x00000047, ISS2 = 0x00000000
[ 2290.029739]  snd_timer bq257xx
[ 2290.029740]   CM = 0, WnR = 1, TnD = 0, TagAccess = 0
[ 2290.029741]  typec snd rockchipdrm
[ 2290.029742]   GCS = 0, Overlay = 0, DirtyBit = 0
[ 2290.029744]  soundcore rockchip_dfi
[ 2290.029744] swapper pgtable: 4k pages, 48-bit VAs, pgdp=000000002a8d4000
[ 2290.029746]  uvcvideo drm_dma_helper rockchip_vdec drm_client_lib
[ 2290.029748] [ffffbf605fe7fea0] pgd=0000000000000000
[ 2290.029749]  rockchip_rga v4l2_jpeg dw_hdmi_qp
[ 2290.029750] , p4d=100000002ad3a003
[ 2290.029751]  v4l2_vp9 vsi_iommu v4l2_h264
[ 2290.029752] , pud=100000002ad3b003
[ 2290.029753]  videobuf2_vmalloc videobuf2_dma_sg
[ 2290.029754] , pmd=100000002ad3f003
[ 2290.029755]  inno_hdmi
[ 2290.029755] , pte=0000000000000000
[ 2290.029756]  videobuf2_dma_contig
[ 2290.029757] 
[ 2290.029757]  uvc v4l2_mem2mem dw_hdmi videobuf2_memops dw_dp videobuf2_v4l2 dw_mipi_dsi analogix_dp videodev drm_display_helper videobuf2_common cec panthor drm_dp_aux_bus mc drm_panel drm_gpuvm onboard_usb_dev drm_kms_helper drm_exec gpu_sched pwm_bl gpio_charger backlight pci_endpoint_test cfg80211 rfkill fuse drm [last unloaded: hantro_vpu]
[ 2290.029777] CPU: 6 UID: 0 PID: 0 Comm: swapper/6 Tainted: G      D             7.4.0-rc6-cb-av1+ #1 PREEMPT(full) 
[ 2290.029781] Tainted: [D]=DIE
[ 2290.029782] Hardware name: yourland YourLand CodeBook/YourLand CodeBook, BIOS 2027.01-rc4-gfc1679cee0e5 01/01/2027
[ 2290.029783] pstate: 804000c9 (Nzcv daIF +PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[ 2290.029786] pc : _find_first_bit+0x1c/0x44
[ 2290.029791] lr : try_to_wake_up+0x23c/0x500
[ 2290.029794] sp : ffff800080033d60
[ 2290.029795] x29: ffff800080033da0 x28: ffff800080033e50 x27: ffffbf605ff36000
[ 2290.029798] x26: ffff0004fdef89f0 x25: 0000000000000008 x24: 0000000000000000
[ 2290.029800] x23: ffffbf605ffc4d0c x22: dead000000000122 x21: 0000000000000000
[ 2290.029802] x20: 0000000000000003 x19: ffffbf605ffc4500 x18: 0000000000000000
[ 2290.029805] x17: ffff40a49e083000 x16: ffff800080030000 x15: 0000000000000000
[ 2290.029807] x14: 0000000000000003 x13: ffff0004fdefafb8 x12: ffff0004fdefaff8
[ 2290.029809] x11: 0000000000000028 x10: 000000001afa09c3 x9 : ffff40a49e083000
[ 2290.029812] x8 : 0000000000000001 x7 : ffff800080033e58 x6 : 0000000000000000
[ 2290.029814] x5 : 0002000000000000 x4 : ffff0004fdef89f0 x3 : 0000000000000000
[ 2290.029817] x2 : 0000000000000000 x1 : 0000000000000008 x0 : 0000000000000000
[ 2290.029819] Call trace:
[ 2290.029820]  _find_first_bit+0x1c/0x44 (P)
[ 2290.029824]  wake_up_process+0x18/0x24
[ 2290.029826]  process_timeout+0x14/0x20
[ 2290.029829]  call_timer_fn.isra.0+0x24/0x80
[ 2290.029833]  __run_timers+0x21c/0x260
[ 2290.029837]  run_timer_softirq+0x8c/0x100
[ 2290.029841]  handle_softirqs+0x11c/0x2a4
[ 2290.029846]  __do_softirq+0x14/0x20
[ 2290.029848]  ____do_softirq+0x10/0x20
[ 2290.029851]  call_on_irq_stack+0x30/0x48
[ 2290.029853]  do_softirq_own_stack+0x1c/0x40
[ 2290.029855]  __irq_exit_rcu+0xec/0x120
[ 2290.029859]  irq_exit_rcu+0x10/0x20
[ 2290.029862]  el1_interrupt+0x3c/0x58
[ 2290.029866]  el1h_64_irq_handler+0x18/0x24
[ 2290.029868]  el1h_64_irq+0x78/0x7c
[ 2290.029870]  cpuidle_enter_state+0xac/0x320 (P)
[ 2290.029874]  cpuidle_enter+0x34/0x48
[ 2290.029877]  do_idle+0x144/0x300
[ 2290.029881]  cpu_startup_entry+0x34/0x40
[ 2290.029883]  secondary_start_kernel+0x138/0x158
[ 2290.029886]  __secondary_switched+0xc0/0xc4
[ 2290.029891] Code: 91010042 91002000 eb01005f 54000122 (f9400003) 
[ 2290.029893] ---[ end trace 0000000000000000 ]---
[ 2290.029895] Kernel panic - not syncing: Oops: Fatal exception in interrupt
[ 2290.029896] SMP: stopping secondary CPUs
[ 2291.196565] SMP: failed to stop secondary CPUs 4-5,7
[ 2291.196568] Kernel Offset: 0x3f5fde7b0000 from 0xffff800080000000
[ 2291.196569] PHYS_OFFSET: 0xfff1000000000000
[ 2291.196570] CPU features: 0x1,c0000000,02e00054,02300a42,0800e20b
[ 2291.196572] Memory Limit: none
[ 2291.268223] ---[ end Kernel panic - not syncing: Oops: Fatal exception in interrupt ]---
