Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980714;
	b=APQfe1To4hyOKojT9+e0/X1f6RW7KihetOL7WdV6cTPMwyxu0FAS8ZmzQc9cq8XtEv5M
	 7pjLHBi16Taq41H2kjZQdobk3eU61d485XtanOPC1vn2Eb4Dt+bMuqMj/fNLdnyIO6e7t
	 m2yoB/hjbfDnn8QnzZe17HfPJJ2wn1v6KGGwp7HKc88lYionY5mOeSXBrTXcuz5nU9hRX
	 Krc/lNyWV/TqmucJbv/BZhb/Y9uCPTtij8ya1PYP1hZZoVRwHx6v09Y9CLpstWJ7zFcMG
	 kyU4zW8+hdbI4DcKHY7D8LVJhy3vM0SC77koFzOkf7SWKd0ds/aeUh/Zfv9TiyHrPiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
	b=397Rs2IMC7DViiDgPiZCNQADdupFuYpJpVMivZL51KcOfy0ZPJQe3iCIocZpn6XaqCcU
	 gMS2PtmHxcc0Pg6JqwZAVnbg094TPTIztrRD+Iahw42f54raF/H23XjlkRicWgjKjil5w
	 aZjpplpDCNBS5d7bVfY9H+zSd0r0JLtRSvxXhiEUw84iV1XRcgVzYqr/10uzU+54LSjfE
	 Ih6oMzoWzMHTVwvxabj5zX7tduhZDaf9+nuJIZoItCXpE7EYViq0QxpezzM8j3nGy1vrm
	 n0Uw/fQQYopOGn+SeTfXw3BmvjVminNSFsdo/ZFeUMZPsDk1DHuJhaxPi1K67BW2eqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Bz7vBK9b;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE26606A31A
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Bz7vBK9b
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7656669f6so7868435ad.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980712; x=1798585512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
        b=Bz7vBK9bzaDF5MNCprzx/cQH3StPbQFYksdbNxHDlwYUdflZZ/hjCd9OjRcvj3SpHs
         yaRl+QfW3uZyzgyEWBLopVwpx3S85gchG/Nn8Aa4tYRYF+YuVddQdjhwiUrj+i4GPKRH
         VNuwsOj/ejpvM3UQO/QXhxe4r2ixdcxUxzTRMSMR17+2L6w4XCSP4DE3c2MHDlHFXH0d
         jJihttf5Rj1TJ94DnpzHVfrkZQeRRU34TiY1+m6P540owy4CMquIGKgAmq0+7FR8GEM1
         jhZt6AJaDbO3GyuFoMEbcLdmA3jKeyPIpZjRBz21qUXcxWR+WVjzsAoQecsEmm1CHCal
         k9ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980712; x=1798585512;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
        b=afTkBjEwVR/gwLMJZdljw/P/QMu+5/QugkCReuVpFmn6urIgMTK5SUZCgU+K7INFQa
         S3E1mMWuUjLe3YZY9RTYxzdOvfgLjQmKfH7CHcLkLfMlO2Ry1a8p2goJS23ap/ARu3Af
         k4I9Kz/+QarUGH+xOlyzBBThfQBsxwdg8wGMsOEDOK/75BG6tDOutoUh/ExbmM36QBJZ
         IvwSqOzb/wHE9c/kOsl3dRnIEEMQgFZqItCMeRQ5GNTxCa/3tn7ASI/cE/9z7CbuS42J
         DvHCjdemljLyj2IpzdEW1zbgXe5kIJxYHyUXJ7WCK1cyo9lnX7EpQCcc08+BxMul4WUp
         IcTw==
X-Forwarded-Encrypted: i=1; AL+hErGKpD9fpzxXzBg/1itqHQxWmUpIamsdTRFbfWgtyXFfIpGH6qumlCwM9gNUuE/kvO5u83Dtj1W62w==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9bXPdjkO3zHn4rCn4aTHrvmGJzUFDp52aRGtMDzl72DyJALTJ
	kdxTnCBV/cVKCqElgUeoVKvBVbtRH4TMQWlkR0VNqGpt1+/Sdko2b5v7MHTOJ0wM9sE=
X-Gm-Gg: AZFdTZdMhpY0ZkeXIYhaKK7ZreMIx7qKopA47Ebw+QlqpZoLjOp+oOLpy0lYkcnrNOF
	ZUHIHZeKATvxXp9YfEyglLGGG8MZU9uQotB1r3gSCNUks1/muFEToKVzi91Gd6EruCWshWy+yYs
	DbOhlnQ4TGLEsoQTBCtvEeeQ8ixuYB3RY4IouvvjWCDQbvDnE9gu6pBLiXBtc2SyDNgCbAXE1Cj
	7TvJDzoHISsSsjqarMODhHkAnloWwJ/lKJzu96w/DApnUmAkfN3QiFDL+yz++U3sD7eSpEEpLMT
	nUXyEvx7FG3/mHdWSJda/wD0IF8o9y4qeu/XEXeH+jHMr/touc74h8ASHjODC9Qj3iNDus9LoOY
	KD9vcXdbQChlepr/ugf913wjTwdwkk9aQfdmfbalJOGpTCKd2ymuXdbVEFovqB8X19PosUL3Pzw
	1e5wp2z/qNjUybJhUPgJSAVbzdDi8PAj1la2oiTJ+7nsQVp8hlT9UvzCtuoagHyAIWfpb4Vetao
	c8iNw5ezDZApHZ2NjhPi7EMnJBwRIZQXq1Lar3UkYbsNtEYWvTjIrRJgJtnitVJtnMFg5KRKmiE
	YUtomldzSCMI29/PcJvrNwZxwNav1tl/vCOIIX/cen4seRPQRjoZzDESJdIPYRayusDurebiN5P
	21UKaWf08e4fnksoQGbb72cqPtxzT9o+VnQwWJbfDsz/qHzIwkZMTbyVVmk790Szc1Ed55/Pe/I
	vlT+xJUYkWMf3PXKFG
X-Received: by 2002:a17:903:9cc:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f7723a4f45mr31890115ad.42.1797980712356;
        Tue, 22 Dec 2026 15:05:12 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:12 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 3/6] powerpc/swsusp: Touch the hard lockup watchdog on resume
Date: Wed, 23 Dec 2026 10:04:42 +1100
Message-ID: <20261222230445.35663-4-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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

The hard lockup watchdog measures in timebase ticks. A kernel resumed
from a hibernation image still has the heartbeat time of the moment
the image was taken, while the timebase now reads whatever it reads in
the machine that was booted to resume. When that is less than the
stored heartbeat, the unsigned difference is enormous and the first
check reports a lockup:

  watchdog: CPU 0 self-detected hard LOCKUP @ pick_eevdf+0xb0/0x310
  watchdog: CPU 0 TB:14694510923, last heartbeat TB:14785700139 (17582052945076ms ago)
  watchdog: CPU 0 became unstuck TB:15883470830

That is from a QEMU pseries guest under TCG, where it happened in 2
resumes of 3 with this patch left out of the series. Under KVM it did
not happen in 3.

do_after_copyback() already calls touch_softlockup_watchdog(). Call
touch_nmi_watchdog() instead, which does that and also restarts the
hard lockup heartbeat of this CPU and clears it from the SMP
detector's pending set. The other CPUs are offline at this point and
start their own clocks as they come up.

do_after_copyback() is shared by all 64-bit platforms, so this
changes what runs on resume on each of them.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 160005f13718..c569e11b69f1 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -32,6 +32,6 @@ void do_after_copyback(void)
 	}
 #endif
 	iommu_restore();
-	touch_softlockup_watchdog();
+	touch_nmi_watchdog();
 	mb();
 }
-- 
2.56.1

