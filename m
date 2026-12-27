Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360265;
	b=1YfaRfUqsjahKV+4jpxwtorNTJIh44QWQtIVLrUjNgcri9P+LXb5mCEr1CeKoJbgFWri
	 7Mdi0YYXTAPzu8VmeMCQbi0MUZzNicstQkBvakp+XFfMllgGL2j6GGYWcUmCoZG5jp155
	 4klE90g7NbnGtqPH1rd5aehg/K1AjaTQ3wnO88Sf87T4O8SbGfI+YCTI6SUsNZf6f5yzV
	 yLmPTVFZygMFVM9rbOSmo4EISNxPOYh3h3QulvAKb4yhxgQwcC20iVLTdp9xN0EoTnPqr
	 TRlitwLEs4pcpJrvpcCIKjcZFAEx/vXsQFHvf1cvEj2/HbiI70W30McVOhSFzgHrlbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360265;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=VMcvrKWRG8o63WYoR+VGQy6T31Qh14vyFJZIVz/D/i4=;
	b=UisjI2E03wNqmuzP3zELMkdEIxXjxEZo5L8gv3L081n4dqAg8IZaHN2wr28Ka14V7JUU
	 UL53WiDobUgoklKyVc7oDbA7SB/FPwNGD3vXO4cGt5K4PmHNMD5HNGtrWwz0F08oPo38P
	 5PH4VMCYagfdsQPfn3FHCPm1yR5UtYErF8atu6nKacGZKqlBT67eLx3m4ukDK6AA95NKf
	 CrFxsWCDLkR5yxOMjov959NqnG0vG52dy5tVVc5kxj2S0iXzc235DQyNeOCrmEvPnRv3G
	 /lYWIzz9eYOlq39VNfUwEwAoeLZg4KF5+YmGVn3uxEBYbenaI02SpDqa0JEwR0xlKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=jlKBclwu;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F29606A31A
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 08:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=jlKBclwu
Received: from abreu.localdomain (dynamic-089-012-032-146.89.12.pool.telefonica.de [89.12.32.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 3E3DC4C4DCD733;
	Sun, 27 Dec 2026 09:29:52 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-pm@vger.kernel.org
Subject: [PATCH 2/2] PM: suspend: Warn if mem_sleep_default= state is not available
Date: Sun, 27 Dec 2026 09:29:33 +0100
Message-ID: <20261227082935.378391-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261227082935.378391-1-pmenzel@molgen.mpg.de>
References: <20261227082935.378391-1-pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798360192; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=VMcvrKWRG8o63WYoR+VGQy6T31Qh14vyFJZIVz/D/i4=; 
	b=jlKBclwuzMD4JnGS4Tb6Z6Yk2rFKoVt6JcwHi/m222X2VYgZnzYqp6sZmHS66xV55a5NmoSJqdIL
	0Zld8Blsj/bH9ywLawS5DgGwyGnSK8Toga514pGDpkxQ02/YX9VTNBydLn71aPXPykemA0kyyZZkb9
	010zwLVpaKFCpC4Onp2uja0a1b7aMdx4XQAq/pUioxvvTXek5UI4dIjXIBy4i5x9g+M44OKQFWdG3M
	FLn6UnwmVAWHOo2oYmSuaI/KnXTkTsIZvZq/BKFsIeq9wfP4W1XIaHKkRWw08dSZuZLCmfWgi236lA
	fTuda98Cpq7iBukTroRy+Xf/GXJhGYKw==

If the platform does not support the state requested with
`mem_sleep_default=`, the kernel ignores the parameter silently, and the
user has to compare /sys/power/mem_sleep with the command line to notice.

Log a warning with the state used instead:

    PM: mem_sleep_default=deep is not available, using s2idle

Check in a late initcall, after built-in platform code has registered
its suspend_ops.  If they come from a module, the state can still become
available later.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Developed with the help of an LLM (Claude Code), which found the cause,
    wrote the patch and ran the tests.
    
    Besides the Dell XPS 13 9310 (no S3; v7.4 based kernel, 60 s s2idle),
    tested in QEMU q35 before and after, with and without S3, with the
    parameter unset, deep, s2idle and shallow. As a stand-in for PSCI, the
    same was run on x86 with fake suspend_ops registered before the
    parameter is parsed; not tested on arm64 hardware. In QEMU, s2idle was
    only tested with pm_test=devices.

 kernel/power/suspend.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/kernel/power/suspend.c b/kernel/power/suspend.c
index 4785c7b300346..6a107721428f6 100644
--- a/kernel/power/suspend.c
+++ b/kernel/power/suspend.c
@@ -219,6 +219,18 @@ static int __init mem_sleep_default_setup(char *str)
 }
 __setup("mem_sleep_default=", mem_sleep_default_setup);
 
+static int __init mem_sleep_default_check(void)
+{
+	if (mem_sleep_default < PM_SUSPEND_MAX &&
+	    !mem_sleep_states[mem_sleep_default])
+		pr_warn("mem_sleep_default=%s is not available, using %s\n",
+			mem_sleep_labels[mem_sleep_default],
+			mem_sleep_labels[mem_sleep_current]);
+
+	return 0;
+}
+late_initcall(mem_sleep_default_check);
+
 /**
  * suspend_set_ops - Set the global suspend method table.
  * @ops: Suspend operations to use.
-- 
2.56.1

