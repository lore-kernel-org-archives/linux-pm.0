Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836254;
	b=ibRmNzl6wyWOIi7W23e9axjNhS31WAoc09nOKyz0DNF5wN64SiLS9M0ooacbFq9gNJxP
	 sBFZP0rPbqqO3vFgBpMbj8tOifEu7+3xv+Ohn7jyOApWYW/P6doXAo1JzE5Gz0b5WbkdV
	 fd1VBI3iyz1t7rg/9eLl1rwywtlKHAwdK0dOWQn2RIalNl0N7djinWTxunnEYo4SQx5+2
	 bKEOQm1WLEKIwGulQD/xenw3AGjaQXYc5c45/e/VfmZ5RjFTp/naZSfNr/z/nquj+PRlB
	 B1aBESAAo3VND+fNZGGwKfymQb+jfhBSw+m11P45mF7cQM/vwvOWqVeSdHGVgKdl45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836254;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=41a96vOq+j/WUTAFDVtIbYVg4HB4KsWy1F28sqFJMOk=;
	b=gTt/qWVo/Gt0C0u7bBasUzIqrDZj2xhedWVR+bTsNN7b9vI7rGvWeDCl6WuVSNC6XSKk
	 cDIaPFrNOLOZSZFbgaN9iOqdMDXsjQnRADzBxxOFz0NphqRnachOPd6zdJiB1uub0aKi6
	 sF4B/9Xascdz/w4phXHmsUJR50cSl1KNeS8zUdBrD2UNW+FIracEFhHw9Wxedweuv8cCJ
	 wC8YwEHbsG/jzjICylacpoQT4Hb7LfXo56TTSf4d5GgYvqetl+SegbZ2p90akgFEltVJQ
	 zlnXX7lQDQGMoKFTa/c3iSxoWqsrndGojUvcCNISI3JMLuSw2oCAl7ZCR3BdOFFSy4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FzJKgcsi;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850C6606A338;
	Mon, 21 Dec 2026 06:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850C6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FzJKgcsi
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797836251; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=41a96vOq+j/WUTAFDVtIbYVg4HB4KsWy1F28sqFJMOk=;
	b=FzJKgcsi98gczPQg3kX6oihlVdBT9sVIu4/KylzzoaK+t3CNv5PolXru9UwsrTVQmzEfIuDBaSOQUws7vsYLv/w8H60n3IweNF3zBviTk/OxSvuJRbcm9+vFTC0SUSymsItXNZqdR/+RqjY+BIjLt5u1O7rjk283mnebkznJWBc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R791e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHnHUIZ_1797836250;
Received: from banye.tbsite.net(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XHnHUIZ_1797836250 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 14:57:30 +0800
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
To: lenb@kernel.org
Cc: rui.zhang@intel.com,
	patryk.wlazlyn@linux.intel.com,
	michael.hebenstreit@intel.com,
	artem.bityutskiy@linux.intel.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xlpang@linux.alibaba.com,
	qinyuntan@linux.alibaba.com
Subject: [PATCH v2 3/4] tools/power turbostat: Restore u32 truncation for raw counters
Date: Mon, 21 Dec 2026 14:57:23 +0800
Message-ID: <20261221065724.620430-4-qinyuntan@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261221065724.620430-1-qinyuntan@linux.alibaba.com>
References: <20261221065724.620430-1-qinyuntan@linux.alibaba.com>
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

The u32 size option truncates raw counter values to 32 bits for display.
However, print_hex_value() now prints the full value even when the width
is 32 bits. For example, 0x000000edc994ba0d is printed as edc994ba0d
instead of c994ba0d.

The print helper cleanup replaced %08x and the unsigned int cast with
%08llx. The field width is a minimum, so it does not truncate values
that need more than eight hexadecimal digits. The cast was needed to
discard the upper 32 bits.

Restore the cast and %08x for raw counters up to 32 bits wide. Leave
64-bit raw values and decimal counter formatting unchanged.

Fixes: 092b76a3253f ("tools/power turbostat: Cleanup print helper functions")
Acked-by: Zhang Rui <rui.zhang@intel.com>
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
---
 tools/power/x86/turbostat/turbostat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/power/x86/turbostat/turbostat.c b/tools/power/x86/turbostat/turbostat.c
index f93ff1caae42..e10a76950afb 100644
--- a/tools/power/x86/turbostat/turbostat.c
+++ b/tools/power/x86/turbostat/turbostat.c
@@ -2906,7 +2906,7 @@ static inline int print_hex_value(int width, int *printed, char *delim, unsigned
 	char *sep = (*printed)++ ? delim : "";
 
 	if (width <= 32)
-		return sprintf(outp, "%s%08llx", sep, value);
+		return sprintf(outp, "%s%08x", sep, (unsigned int)value);
 	else
 		return sprintf(outp, "%s%016llx", sep, value);
 }
-- 
2.55.0

