Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246606;
	b=sx1vS/wCMogByuLzRFlQf8P3Ol4MYzhk+9wOx7jqcFcp76pex2OyJKbbTrE4u/x45+1l
	 ayitrUR2AroPscKS4YnBGhiTzJVUs7k6uC1VPtAfPAeicdfiL9ylloQYY/VDzk3fhkoYd
	 mD4wdVb8/JIv4bGBM9oQXZ71M+F1L+bzsWE1AHdtqlOZacrMZ3uIu5jILq/jVffYFNv0C
	 crMb6CK44L9kvHXgw3qtIErUgpCh6Bdi568GL/stCec1Qg19Mz8ez5rc1lcBFAz29fkC7
	 3Ph+N7kp4UxizKXvtRJAqTpEEO6aW9jSb6xr5GItC4qpFaJP2fqyhfVfPmSm/WoKfUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246606;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=mQ42zn7F99mg+WpFfM8kHsubsM0bslDKhrKXGkzv5tQ=;
	b=MIO7TPpwj7/1skvRVSi/gJzW/0x0vuPO9HsxPA8l8awU8oTkwCODwQ1R4Klvl307v2d4
	 SkfhCYcV4/TMx3fp+72uyUJ4eV+FwKCtYgJ+ihiQiNhW/nye1IHE7RJVekBqudIWJHZBC
	 9uIcU3j6zcoZkdjJrLgC+L6HnjXwlJXHWAudaGCDh9sfTZHcOGJPM9rzKKmFTN3qj62ZZ
	 4XU/1P0EDiGvVpYQj1O/pj2GfqvHgTM5zyzrVS9kW3ik16umEIPdm+m68P5ZKVMaHXqdv
	 lCqojQHe9Tg0GZITCugvMPQjewJSEd/mylQeTUD3iskju0siMlwTGcJ5yYTeoDL0Ehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=d8KbFta7;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83695606B0C1;
	Mon, 14 Dec 2026 11:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83695606B0C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=d8KbFta7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797246558;
	bh=mQ42zn7F99mg+WpFfM8kHsubsM0bslDKhrKXGkzv5tQ=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=d8KbFta7J9cwC2yPcYiSmy/GjdZN09+ffWFOQyEZUkplh7O2Stl9di4Uj3Jt0Xloc
	 SF9WWeDGUT8CEFzvfT1XDSSEb3Y+m/+922j/B/kICsDmJiH8EN91b/H53oCA/ciWUa
	 X0LmontaE4/H+itVK/yhHA1VLB1rLLaKc5XLRBG8=
X-QQ-mid: zesmtpgz3t1797246548t86799a97
X-QQ-Originating-IP: WxAbSIHdag+m90vG7JaPIKQMwy9XfwuOVWNeP2s7bbI=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 19:09:01 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 210577527801021697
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
Subject: [TEST ONLY] efi/libstub: Allow forcing the zboot image base
Date: Mon, 14 Dec 2026 19:08:58 +0800
Message-Id: <20261214110858.672620-1-liujiangtao@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261214105210.669966-1-liujiangtao@uniontech.com>
References: <20261214105210.669966-1-liujiangtao@uniontech.com>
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
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: NNWesLkrH+YrKK6LhHvJrVBaLJ3Czwip9YEWS/o9MtQ7JecfE2XUS8IU
	Myj6yixngKKiiQbDY4iuWXTpc6EzZ8ojxj0OD4ZEndZFWaPy8G2V0pCQn7jnDoM7qf9t+35
	JocaFejnBqD09EMEujooz3SfP+SevleftmeN2ogUfjtSiNfnvJ+0shpD+xij1Jmi8/wj7+4
	Ydd7DN1rHv8IBc+1gEYmEmXSW1x/8XE60RcmFf9ximx2n0DMcG3CX1nLBkDVJ/VhDKQk5wi
	Vklw1ga4c8CzIfkqM6ZNpHgCjxAmp6fp0WiUsrM1OBLv0CFONd6M6z9sgyVBh8BcHrERYeK
	MNVc60krPCqZy6iZVROfwvzsYLkuNIpgt+CqYjgdtYgzJ1Bi+fMLbmHGW1YYOFeMcXDVlw0
	UFAC99qUopK0RQx3KdoR4weebIKO7pipA/IwvL1SyxeWfTFw2WZRnqxOWoh+T3uZueNTs7Q
	A+KHs4BU6Lme3z9X9IGA0/F3QVjDgdvtMjI/djwFwSAxxr8phQGJ59El3eRBMOsaiyqqz/k
	oV+83ySdxUl3FpdcAsDO5f8g5ym7sCApau6TvxElHZfbdk3+jRU7MrDOnck0HzKYacikRl+
	159f+vYf9H9jvK6sQvpDB3q4KdPOwqpKA0Uthc0+EeSfuf1o7/jYCimIOjUYf3PMG4iRwRJ
	2mo2ankdrbhMK8roDIT6Rh50SfiH40XAVWG+qWXXvwxRWUH0vD/0RXYoUp3qUhtNh33uUdr
	FvZgnZws9ZhwxbQ5FI8BFjqv/p9djNgBT6T+VNvwBNy/Vfyp/k5Q0v5ZrKB+ls2c0RbYHx2
	L4wuIMfn3kiqxrrNgp68CGAQEizP8nMzVN3GeDuZHWfnc1+WXYkuzr1N4rtpguZSyr18GeX
	oizvNJBQBWji2u1viBhsjGWpG256GWPU9noSyWnlS9sR8sSi4ya7re4WuC+tjocaKa05pIn
	VI2eF8U/fq1dsGMEhw3UcsQ5lH4Sk7qqM5Ok0KF0CtCSKNwBcI3DQYEZ6ckXEpCbDq1pTek
	N3Hp0V7jrYoZ8+kkQwhTdTiaI30DI5xHUnwSCmdsFTgtthzUVlC6QrNELiiGQOD2vyZuC7y
	m794d1Gwz0O/Kxtr+dquEBqJWdj0cvBeQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: liujiangtao <liujiangtao@uniontech.com>

This patch is for reproducing the LPI table mismatch after hibernation,
not for upstream inclusion. It lets the EFI stub place the decompressed
kernel at a specified physical address.

The test used QEMU 8.2.0 (TCG, virt,gic-version=3,its=on, four Cortex-A72
CPUs, 6 GiB RAM), AAVMF and GRUB, with swap on /dev/nvme0n1.

1. Build the arm64 EFI zboot kernel with this patch. Boot it with
   resume=/dev/nvme0n1 and no placement override. Activate swap and
   hibernate with echo disk > /sys/power/state.
2. With the guest powered off, make two copies of the swap disk.
   Resume one normally. For the other, add zboot_image_base=0x100000000
   to the same kernel's command line for the resume boot only.
3. Compare the LPI table addresses printed at boot. After resume, read
   the data disk and check for NVMe timeouts. Repeat with the RFC series
   applied, creating a fresh hibernation image for the new kernel.

In this setup the override moved the property table from 0x1000a0000
to 0x1034a0000. Only the forced run without the RFC series stalled.

Signed-off-by: liujiangtao <liujiangtao@uniontech.com>
---
--- a/drivers/firmware/efi/libstub/zboot.c
+++ b/drivers/firmware/efi/libstub/zboot.c
@@ -7,6 +7,25 @@
 
 #include "efistub.h"
 
+static unsigned long zboot_forced_image_base;
+
+static void zboot_parse_forced_image_base(const char *cmdline)
+{
+	const char *p;
+
+	if (!cmdline)
+		return;
+
+	p = strstr(cmdline, "zboot_image_base=");
+	if (!p)
+		return;
+
+	p += strlen("zboot_image_base=");
+	zboot_forced_image_base = simple_strtoull(p, NULL, 0);
+	efi_info("zboot: forced image base requested: 0x%lx\n",
+		 zboot_forced_image_base);
+}
+
 static unsigned long alloc_preferred_address(unsigned long alloc_size)
 {
 #ifdef EFI_KIMG_PREFERRED_ADDRESS
@@ -54,6 +73,7 @@
 		return status;
 
 	efi_info("Decompressing Linux Kernel...\n");
+	zboot_parse_forced_image_base(cmdline_ptr);
 
 	status = efi_zboot_decompress_init(&alloc_size);
 	if (status != EFI_SUCCESS)
@@ -61,35 +81,56 @@
 
 	 // If the architecture has a preferred address for the image,
 	 // try that first.
-	image_base = alloc_preferred_address(alloc_size);
-	if (image_base == ULONG_MAX) {
+	if (zboot_forced_image_base) {
+		efi_physical_addr_t forced = zboot_forced_image_base;
 		unsigned long min_kimg_align = efi_get_kimg_min_align();
-		u32 seed = U32_MAX;
 
-		if (!IS_ENABLED(CONFIG_RANDOMIZE_BASE)) {
-			// Setting the random seed to 0x0 is the same as
-			// allocating as low as possible
-			seed = 0;
-		} else if (efi_nokaslr) {
-			efi_info("KASLR disabled on kernel command line\n");
-		} else {
-			status = efi_get_random_bytes(sizeof(seed), (u8 *)&seed);
-			if (status == EFI_NOT_FOUND) {
-				efi_info("EFI_RNG_PROTOCOL unavailable\n");
-				efi_nokaslr = true;
-			} else if (status != EFI_SUCCESS) {
-				efi_err("efi_get_random_bytes() failed (0x%lx)\n",
-					status);
-				efi_nokaslr = true;
-			}
+		if (!IS_ALIGNED(forced, min_kimg_align)) {
+			efi_err("zboot: forced image base 0x%lx is not aligned to 0x%lx\n",
+				(unsigned long)forced, min_kimg_align);
+			return EFI_INVALID_PARAMETER;
 		}
 
-		status = efi_random_alloc(alloc_size, min_kimg_align, &image_base,
-					  seed, EFI_LOADER_CODE, 0, EFI_ALLOC_LIMIT);
+		status = efi_bs_call(allocate_pages, EFI_ALLOCATE_ADDRESS,
+				     EFI_LOADER_CODE,
+				     alloc_size / EFI_PAGE_SIZE, &forced);
 		if (status != EFI_SUCCESS) {
-			efi_err("Failed to allocate memory\n");
+			efi_err("zboot: failed to allocate forced image base 0x%lx (0x%lx)\n",
+				(unsigned long)forced, status);
 			return status;
 		}
+		image_base = forced;
+	} else {
+		image_base = alloc_preferred_address(alloc_size);
+		if (image_base == ULONG_MAX) {
+			unsigned long min_kimg_align = efi_get_kimg_min_align();
+			u32 seed = U32_MAX;
+
+			if (!IS_ENABLED(CONFIG_RANDOMIZE_BASE)) {
+				// Setting the random seed to 0x0 is the same as
+				// allocating as low as possible
+				seed = 0;
+			} else if (efi_nokaslr) {
+				efi_info("KASLR disabled on kernel command line\n");
+			} else {
+				status = efi_get_random_bytes(sizeof(seed), (u8 *)&seed);
+				if (status == EFI_NOT_FOUND) {
+					efi_info("EFI_RNG_PROTOCOL unavailable\n");
+					efi_nokaslr = true;
+				} else if (status != EFI_SUCCESS) {
+					efi_err("efi_get_random_bytes() failed (0x%lx)\n",
+						status);
+					efi_nokaslr = true;
+				}
+			}
+
+			status = efi_random_alloc(alloc_size, min_kimg_align, &image_base,
+						  seed, EFI_LOADER_CODE, 0, EFI_ALLOC_LIMIT);
+			if (status != EFI_SUCCESS) {
+				efi_err("Failed to allocate memory\n");
+				return status;
+			}
+		}
 	}
 
 	// Decompress the payload into the newly allocated buffer
