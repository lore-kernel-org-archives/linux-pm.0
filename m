Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360231;
	b=tH6sorZBp5TXg5lLWmzqo/fnUGyifXbJUSTyDBLwslHbHVTke4t2McpAficRqiJQpxXU
	 9I07XPdyQ5UHsugdFs0dilGBvSLcmPvQRRf3znrWY3tn6m1K3nwZLTCwopgITkreqDzUN
	 vZdqmxhSAbxKS56rQ31W8ExzsB48guR6CRuNmw5j8P2CJ+sA1+nvIQfwqo5JQj/pyWCir
	 k3xu7IF/vX9mLSZTz+k05gx6jrDuw37TRl1HxrExHolKHh7jAWwc3g9Nkg5IgEJny+1yR
	 4jWQ33WnNdBL5UlZKq93czH7hIcKwPpoLfwwNt+LbGgMOD7EpzGkaRUVEEw2C6e07DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360231;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=AxcZ75L7C0pMtS0lmOV2/Kj/NoyyOx/vEtoTQh5TNSM=;
	b=CwqNmyjoORgHQdIRB4go1zBjN2ghID2+rKe9IupcrbyOgS0hC3IRKfdOQo9muWNvoRZy
	 y1a7EP+gzkz3Mui/SSs8F9oC+NuOD/FQzfLJxB0bJOZHSKkWZCJNEhCbcf+Qj+Cnmrf+d
	 Za/JzpRHSpssvqLEwzJ/uJTcS37vLIph4MD89Cw2qIFH+R0PwBYXloVauPAyodmWHiyD8
	 /14GLYNP71j0wDtGAUpogj7C8Ggb+F3cUy2b8fomRuy/1trOadhH4WexLpCp0Qz4SKlMr
	 hXW2uXqD1ZwejmK19wDgmuVfXcrWcMySWvLm63EmmNxH2m/TiyK6y8l2TY8JWSvmaNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="H/NixhoF";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547B6606A31A;
	Sun, 27 Dec 2026 08:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=H/NixhoF
Received: from abreu.localdomain (dynamic-089-012-032-146.89.12.pool.telefonica.de [89.12.32.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 87E634C442F805;
	Sun, 27 Dec 2026 09:29:49 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Maulik Shah <quic_mkshah@quicinc.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org
Subject: [PATCH 1/2] PM: suspend: Do not select unsupported mem_sleep_default= state
Date: Sun, 27 Dec 2026 09:29:32 +0100
Message-ID: <20261227082935.378391-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
	t=1798360190; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=AxcZ75L7C0pMtS0lmOV2/Kj/NoyyOx/vEtoTQh5TNSM=; 
	b=H/NixhoFYXYwbUVeJQLbPRZMPZwQG0ZXSDQBjPnze8pVWOteWS+EkAP86xKst2IrOcaoz240FA6g
	ePyMoCXbKOvsNWkRqmtnkj5kQUXTqpLMQl+RYtp2aJh3KsgNFr7JMlwh/XjHGZcfFEvxUBF0eItUb3
	7YLIMs5e667ZqkLrDT+BKP5rDT9kmGLR5syxW/7I83THss8fAQKH6CkMPutigyBLiu9v0RTW3uOWqm
	w/ydwGCS1ETuwa4L4sas1AysNDhL5VPwDJI6rSIaEo+cMwYf0ELV/+OzBTAjIRE7cVuLaKGBEA9W9S
	2N1da8NaoJmWnCw4nLA54xBVqliyOBig==

On systems without S3, booting with `mem_sleep_default=deep` breaks
suspend:

    ACPI: PM: (supports S0 S4 S5)
    PM: suspend entry (deep)
    PM: suspend exit
    systemd-sleep[235182]: Failed to put system to sleep. System resumed again: Invalid argument

mem_sleep_default_setup() sets mem_sleep_current without checking that
the platform supports the state, and nothing corrects it later, as ACPI
does not register suspend_ops without S1 or S3.  Every write of `mem` to
/sys/power/state then fails with EINVAL, and /sys/power/mem_sleep shows
`s2idle`, but not as selected.  A Dell XPS 13 9310 with the lid closed
stayed awake this way until its battery was empty.

Before the commit below, mem_sleep_current stayed at s2idle in this
case.

Only set mem_sleep_current if the state can be entered: s2idle is
implemented in software and always available, and the other states are
if the registered suspend_ops support them.  That keeps
`mem_sleep_default=s2idle` working with PSCI, which registers its
suspend_ops before the parameter is parsed.  If they are registered
afterwards, suspend_set_ops() already selects the state from
mem_sleep_default when it is supported.

Tested on Dell XPS 13 9310 with `mem_sleep_default=deep`: it now selects
s2idle, and suspend works.

To reproduce the problem without such hardware, disable S3 in QEMU:

    qemu-system-x86_64 -M q35 -accel kvm -m 512 -nographic -no-reboot \
        -global ICH9-LPC.disable_s3=1 -kernel bzImage -initrd initrd \
        -append "console=ttyS0 mem_sleep_default=deep"

In the guest, writing `mem` to /sys/power/state fails with EINVAL
without this patch.

Fixes: 9bc4ffd32ef8 ("PM: suspend: Set mem_sleep_current during kernel command line setup")
Cc: stable@vger.kernel.org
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

 kernel/power/suspend.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/power/suspend.c b/kernel/power/suspend.c
index 32c055df02da7..4785c7b300346 100644
--- a/kernel/power/suspend.c
+++ b/kernel/power/suspend.c
@@ -205,7 +205,13 @@ static int __init mem_sleep_default_setup(char *str)
 		if (mem_sleep_labels[state] &&
 		    !strcmp(str, mem_sleep_labels[state])) {
 			mem_sleep_default = state;
-			mem_sleep_current = state;
+			/*
+			 * If the platform has not registered its suspend_ops
+			 * yet, suspend_set_ops() selects the state later, if
+			 * it is supported.
+			 */
+			if (state == PM_SUSPEND_TO_IDLE || valid_state(state))
+				mem_sleep_current = state;
 			break;
 		}
 
-- 
2.56.1

