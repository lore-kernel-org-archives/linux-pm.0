Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245679;
	b=MTf+0HBS/tLTZhNCMoiM1OSAP0JQwpoIsYQk4DQ8Hxa4o9FkTP4+S8c1Ocx7T4epyGyV
	 zfK3It5PoKgyxJ5LXKHxCoiHJIEyrMfaEjzXUCEKeXeMOxFnVlymcskO6u25n67gP7waJ
	 FQOpwzwFibxUbtsq1+OnwxqYj/WhuahOmPwMAXNnyP5kENT+aurcanzhdecEJULOA7a0v
	 0lGUz4b34vYUEmuCMvkRyxarn7R6Jvnj+DFvHQOsDgWt5G6wIUqxr3zerg5VR18xRcEAt
	 IN2WYoxuKeUDUIz2uONd9I93/M4alfobsMnBB8MZJYR7wQrkTeQEM1XnzcSPoT96l+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245679;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=RaDo6bs41N3isUBJsgv3JOvVAfqmdvx13bu73dWlh5Q=;
	b=xI2w6THfaucSL5y7GJhJkUX7enLkKpqe03O6Pjt9S8P9JAFHCAt6aCteojAV+K4pU0ti
	 3IXOFAyJkGKQxHmMxEWOznp9jIVc7JPMTxIlsOx2yRjgPnPNWYaUeqvU51Wew+hxiGkvP
	 2F6aFyWtqLISQ4b76pQb1kT3FGkFSYyWtlQMXJixQGPqZExdc7pG8QG9Qu2VlkGmTETMi
	 HjcER6gF7x9oK3tQ1aNb0BLjlFWTTqExGTrytQqej09yL3m+sHnOviH7r6I07XxD2JAwo
	 zIpjWrFerkw21Tpw3fxyydp9ByHELCbVnklviI1wenGcY2Fsjuotud/3/RCcj4itTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=VcMc38jc;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A39E606A6AA;
	Mon, 14 Dec 2026 10:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A39E606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=VcMc38jc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245625;
	bh=RaDo6bs41N3isUBJsgv3JOvVAfqmdvx13bu73dWlh5Q=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=VcMc38jcDmV2xCeWx6rSvFy5F7p7TD5N/tmmkZXzLKnDVyz+WKt3aTIWVRhyFH4bM
	 f0qPXe7a9NW4LGkUU+8g1He9LvoJtuxKqbbdhhit8CDi6A8dCh3MhYYlIR6vA4hIbE
	 fEGoucQ5aDzb9QDx8Ca7rP42F8Jtuj9Uhq8I/VUE=
X-QQ-mid: zesmtpsz1t1797245613t883e2e94
X-QQ-Originating-IP: +LaNurilP6AX8RQjDFoJMVlD2Jl3Cwt/FoiF173E45M=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:24 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4006696859840308834
EX-QQ-RecipientCnt: 10
From: Jiangtao Liu <liujiangtao@uniontech.com>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@uniontech.com
Subject: [RFC PATCH v1 0/4] irqchip/gic-v3-its: Restore LPI tables after hibernation
Date: Mon, 14 Dec 2026 18:52:06 +0800
Message-Id: <20261214105210.669966-1-liujiangtao@uniontech.com>
X-Mailer: git-send-email 2.20.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: M9AquE43KVihLHwCfPzfXL997DvmsyBXUMiXaDwk7jfQ5vfUDXSlW3Zr
	2RjSJZ3VDQrai7QuefFY1dyJYlEh6QpfKRzotDxCjN0tsZweiW1GoCfK0amE2L1QaJjArUh
	eo6DeTl5DhNA+VbIPi8LDLIV4XaTRHTHz0zOjz+H24cjYqQIpyvNIuBL9cdWgjzovEBY4AY
	U3zt4csG+QNjeMBwxsZ2M5BPKrfBqgkYOxHFwdFPnoyvrcu8XEXXY9iXNR7URuQUpq4vi8G
	vcxqE82UIaZry00YqQr1EE8OsJLt+ZJus6keTE+uOY0q80kDm3t7KAXZTw6pfADqaQuZjx+
	S09EeH0X3/4ZfZD3y8HlWNisLAN3uEfhODP/4PA/VvjpzTXbcOm+/0BTnWF1p/mR32c/kRW
	CRpn+mlcbgtC920nXw11rBuDx41d84CGIQv2dJACuhoQLzee6a5iHOWJ4/OLq3paR6rJ9Le
	DIgDaPEg+NIlumZgcqfRaH9LiBpv75PQS+m8Z2MlUTRDA4x/OeZvd7gVcmZAZz+kay0ZGhX
	TL+WlXB2al7twt7xUcqa6JTxPXuaQ+S+vHeFDCJOVaq7j4Z4Weu+y1NIGQmpMW/0jSW1ApH
	VFPh93CJD8RoO7qORW39WICSc61Fzk7/aebL92y6t6ImZMW3wKjbzLd22zwLfZFVIGQgjVJ
	AHXEOWrFayKflNna694nfkOC/GOPqVgBC7wncIBiDtWCwPtQZU1EbBxe2JPCUML9VqIxo3l
	QgQVKIlqBFRwGKC2JjO00GHwLFxO+lasvENdYpo0znMzoc+bjsTb8DoVRDAzKlEPr9rNQkY
	7sOa6BqOVE6DGecEQI1R7ZhmJsjBZl9RLoRL0doRDA50ZRZbApOxFYyZth9ypL7uAd77W59
	3AY5Acuz5G33bdb0V6W3xLVCylrQfX/TRaUvTqGvR2R7uE6dUM0qFoZF6/zxue6TpbN8Fb4
	5K4nrTCIafDfGyM5rDLHRcqVneDLiPbgDclqtlJfLs8zVuM3ifPVAbY9slXNrenIkbH6su0
	uRmYKaNnBMLTaKoQlEOz5UoExz5Qo9BdxGxZw0XkhTYhrecRCffkogaJ5HmGzZb3MrjGLX3
	pFHa+ObMxLxxCmhPjh1IPlRoON2dR6ZjYzNGzzKyseCKgZoJnJnDPASa+59kD3dUw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Intermittent NVMe I/O timeouts after hibernation were observed on an
arm64 M90F (Phytium D3000) running Linux 6.6, without forcing kernel
placement. In a failing run, the restored kernel updated the LPI
property table at 0x2000270000, but GICR_PROPBASER still pointed at
the resume kernel's table at 0x2004a70000.

This mismatch can occur even if firmware initializes the GIC correctly.
Before reading the hibernation image, the resume kernel programs the
redistributors with its own LPI tables, which may be at different
physical addresses. Restoring the image brings back the original
kernel's table pointers and per-CPU LPI initialization flags, but the
ITS resume path does not restore GICR_PROPBASER or GICR_PENDBASER.

This RFC addresses mismatches on redistributors where software can
clear GICR_CTLR.EnableLPIs. On the M90F, the bit remained set after
an attempted clear. This series would panic on that mismatch rather
than resume with the wrong tables. It is not a fix for the M90F.

The first two patches factor out the RWP wait and table programming
helpers. Patch 3 identifies syscore resume in a restored image. Patch 4
quiesces all ITS instances before restoring initialized redistributors
and re-enabling the ITS. On the resume CPU, it remaps internal
collections and issues INVALL for valid external collections without
another MAPC. Secondary CPUs follow the existing startup sequence.

This covers dynamically allocated tables only. It assumes initialized
redistributors remain accessible while secondary CPUs are offline.
Matching live pending tables are left untouched; cached pending bits
and non-coherent systems need further analysis. Is GICR_INVALLR also
needed on DirectLPI systems? Feedback on the PM predicate and stopping
resume when the tables cannot be restored safely is welcome.

I tested on arm64 QEMU 8.2.0 virt (TCG, GICv3 ITS, four Cortex-A72
CPUs, 6 GiB RAM) with swap on NVMe. Both kernels used the same base,
configuration and test-only EFI stub change to control resume kernel
placement. That change is not part of this series.

Each kernel wrote its own hibernation image. I resumed one copy with
normal placement and another with zboot_image_base=0x100000000.
Each result below is from one run. A pass required a matching SHA256
checksum for the data disk after resume and a normal guest shutdown.

                         Normal placement    Forced placement
  Without this series          PASS                FAIL
  With this series             PASS                PASS

For both kernels, normal placement kept the LPI property table at
0x1000a0000. Forced placement moved it to 0x1034a0000 and changed all
four pending table addresses.

Without this series, the forced run reached hibernation exit but
stalled while reading the data disk. The guest reported:

  nvme nvme0: I/O tag 24 (9018) QID 0 timeout, completion polled
  nvme nvme0: I/O tag 0 (1000) QID 0 timeout, completion polled

The host stopped the guest after 155 seconds. With this series, both
runs completed with matching checksums and no NVMe timeouts.

The original diagnosis came from the M90F investigation. I used the
OpenCode AI assistant to review the series, draft the PM and ITS
changes in patches 3 and 4, automate the QEMU comparisons and help
write the cover letter and patch descriptions.

Jiangtao Liu (4):
  irqchip/gic-v3-its: factor out RWP wait helper
  irqchip/gic-v3-its: factor out per-RD LPI table programming
  PM: hibernate: Identify syscore resume in the restored image
  irqchip/gic-v3-its: Restore LPI tables after hibernation

 drivers/irqchip/irq-gic-v3-its.c | 215 +++++++++++++++++++++++--------
 include/linux/suspend.h          |   2 +
 kernel/power/hibernate.c         |  10 ++
 3 files changed, 175 insertions(+), 52 deletions(-)

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
