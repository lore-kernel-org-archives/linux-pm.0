Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918464;
	b=PjdwKcupnp3o+y1of7nbYISwxtf6jjBX9Bcy6yZnjSoirIZH2L0dXbYKgCaab42JYmao
	 IlaGy8b3NeBfaXPZAzkMvYfnX7vNx/5QiJdjRlUSQcPEvpgsWjh/+xMODiQ9gCrSWeTtt
	 WgvSoDilR+KJbxywX7bHAzpv+tLPTk4G1Hu3Jq+1gN6283HaNp5ya3ig9oyZi1XUQQn26
	 cqKIN3tHXYKYBbbd33Ww57NA0d4lXtaOKVZ7jcR1WcTGd/Aks8ypiKn6koT3hox+f7rD4
	 ep0Wr0sRLkpKf5vWnwCo6FjDlgzH4cJ7jBUfBVe/HCNs1DcevqUJzW3jw0i0yw9AKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918464;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bykD4P7F30JH3nGEbBFAm2RXRg0+/cqhDzAcn/Lts+0=;
	b=HdO8qV8lJrmB4x2TzfEia6iA9CXNVWK1grWTpz7JBXezeBdB4LSfQZqWc/U2AYgXLRBu
	 XHVccnRx2WsaUieZqdBF4+rchQfo6Aqg5K1rJqkZQNpyiVze7A+LWu9xb+ZvPV2GMY5jg
	 5RMGjJdEMd9Ndmwi8vMTZtL4n4Jh2q04353iNgfIHMuaKFYzZdXRBIqWbmpIVMx+Gn6aU
	 +UHQRNhILegXh5gXErjCq9BA9WRo7gviP3e7IiJKN6fde+i9cr2078O0zTgk4kcx446NQ
	 oVFqouFE5hj3CC78LNQ1LWKOoqfwqd2yDv+oedUVsWtiIa/x/4eePtn4nqcT7y1+9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EUf7zTKF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="9K/gGSB2";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF26606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EUf7zTKF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9K/gGSB2
Date: Thu, 10 Dec 2026 16:00:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918460;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=bykD4P7F30JH3nGEbBFAm2RXRg0+/cqhDzAcn/Lts+0=;
	b=EUf7zTKFVg1R7VaiwOFr8pu6xIMlpciDy5m+pAt+v2SZwb4r0snnCIUqUWiLiTnr5+wpzf
	D0lQIf7sxe/0wMEoa/DTD33RZt0oFtPS+wpmJakLUGfI57vtIBK/dUHwz78RUodmD49TW6
	D1juh62psOuos6O5ipVxQn4J1PUzGMjj5m3HoEEIjToiG0NbQYWpSaQ1X1rJgXrUzImGtM
	X3M8NLVHByzd9FBPHFYxvolKr3toCZAXH3Tx3jasjZ3w4vGu1ch0mCk+lg76Hih0WTnGMD
	72kXCWfN5ndskMxX+ygpfcz1E2fCj0CsJEPE+OeCx/OkgIJ65fPAznAP5nl7uQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918460;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=bykD4P7F30JH3nGEbBFAm2RXRg0+/cqhDzAcn/Lts+0=;
	b=9K/gGSB2l9CwQVUq6wfnyhu6kLeq9/Z67U32FYq0jnRvAUUibr4Z4zAUUMyiIawWpk9mO0
	xWiQZleCT5poMpBg==
From: "thermal-bot for Florian Fainelli" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpupower: Include stdint.h for int64_t
 in the CPPC helper
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
 Shuah Khan <skhan@linuxfoundation.org>, daniel.lezcano@kernel.org
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691845699.3153827.1447023199500282113.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     4dc30570ed7d65a13bb68048ae3a3451265b6533
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//4dc30570ed7d65a13bb68048ae3a3451265b6533
Author:        Florian Fainelli <florian.fainelli@broadcom.com>
AuthorDate:    Tue, 20 Oct 2026 14:47:13 -07:00
Committer:     Shuah Khan <skhan@linuxfoundation.org>
CommitterDate: Mon, 23 Nov 2026 14:00:23 -07:00

cpupower: Include stdint.h for int64_t in the CPPC helper

cppc_show_perf_and_freq() uses int64_t without including the header that
defines it. Building cpupower against musl fails with "unknown type name
'int64_t'" because the other included headers do not provide the type.

Include stdint.h directly instead of relying on transitive declarations
from other C library headers.

Link: https://lore.kernel.org/r/20261020214721.428420-1-florian.fainelli@broa=
dcom.com
Fixes: 68f34fad760b ("cpupower: Add generic CPPC performance display")
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
---
 tools/power/cpupower/utils/helpers/cppc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/power/cpupower/utils/helpers/cppc.c b/tools/power/cpupower=
/utils/helpers/cppc.c
index 3493ce8..e0e9784 100644
--- a/tools/power/cpupower/utils/helpers/cppc.c
+++ b/tools/power/cpupower/utils/helpers/cppc.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
=20
 #include <stdio.h>
+#include <stdint.h>
 #include <errno.h>
 #include <stdlib.h>
 #include <string.h>
