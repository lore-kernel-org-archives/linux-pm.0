Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611321;
	b=mNUE1wH4D3LI/gYdX6NXQ/1YYcuyADT6PAiIglaarCgjqLAMq34E47qc/kS5m37EkpkW
	 RTeVGmpokU5rwynTvjT3LsHSQkpKHFo28bUpKew4HbBWM6q7+ZMtUnLz+CekCExNPtwDD
	 MECTRntMcvuZ3SGbNxYPWe40zkfRgg2hySp0uETO1Efjc6CuoGSnT1o17IjWF1ssjjRSx
	 co2BYuTcg+hfaHZb4U7bi5XgcjkH1w8MAgSd0opheCOT1vA1qdBvN2CiawnC/wo98nsxf
	 rO71ElVkwUf/C3OxNjf++cdjQuSArGte2rglW9pRW8Tk/dGp+jZWtwNrqIxZ4eXwU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611321;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0OJN4lEn0AqwawfuV3rUaTmwtcWqVaeFak3QXerPR+0=;
	b=sxq4kh62dkdE5UbnfkcRJNAXTx5ygONmizRz2ELjjXedQ4oc78Smq6t8VABeyhbmThjA
	 cuDAxxub34XBrFMS6dIMJJY+xYVCWtOWt5MQHRtrinpWo8BI+VTdAnGNsUgXiXCn1chgO
	 jonn84NiERjjmLqQ4SGcCop3l2XnUfm0yErXdAGQLieEmm8Cnza7inqC86kc6ZUVy3q0C
	 b8xERIFY6e7vql2Xwd2MI0BquktUI17+QDB9O3VVi4LAVY0YZORa0/8upWNiEcdsXmQFE
	 rlkKrn8Pv8M0ennXseOz0CtUa774m2BN3I4Q+Cat49K6OCVSxHtYXxjhfVNjKq2hopw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.53
Received: from lgeamrelo13.lge.com (lgeamrelo13.lge.com [156.147.23.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E581606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 02:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E581606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgemrelse7q.lge.com) (156.147.1.151)
	by 156.147.23.53 with ESMTP; 7 Dec 2026 11:41:51 +0900
X-Original-SENDERIP: 156.147.1.151
X-Original-MAILFROM: trieu2.huynh@lge.com
Received: from unknown (HELO trieu2-huynh-trieuhpn-ubuntu24.bee-live.svc.cluster.local) (10.159.39.28)
	by 156.147.1.151 with ESMTP; 7 Dec 2026 11:41:51 +0900
X-Original-SENDERIP: 10.159.39.28
X-Original-MAILFROM: trieu2.huynh@lge.com
From: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
To: Todd E Brandt <todd.e.brandt@linux.intel.com>
Cc: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>,
	linux-pm@vger.kernel.org
Subject: [PATCH] pm-graph: avoid IndexError on empty ethdev output
Date: Mon,  7 Dec 2026 11:41:30 +0900
Message-ID: <20261207024130.3916245-1-trieu2.huynh@lge.com>
X-Mailer: git-send-email 2.43.0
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

The ethdev command info is parsed from ip -4 -o -br addr.  If the
command returns no output (no IPv4 interface, or the loopback
interface is down), split() still yields one empty line and
cmdinfovar() indexes line[0] before checking it.

Skip empty lines while looking for an interface in the UP state.

Steps to reproduce
==================
(*) Minimal QEMU/KVM, 4 GiB, no DHCP/IPv4 interface, loopback down.

    sleepgraph.py -m disk-test_resume -skiphtml -rtcwake 5 \
        -o pmgraph-qemu

(*) Observed that the tool stops before hibernation:

    Traceback (most recent call last):
      File "sleepgraph.py", line 5506, in executeSuspend
        sv.cmdinfo(True)
      File "sleepgraph.py", line 1127, in cmdinfo
        args[i] = self.cmdinfovar(args[i][1:-1])
      File "sleepgraph.py", line 1115, in cmdinfovar
        if line[0] == 'e' and 'UP' in line:
    IndexError: string index out of range

  At that point ip -4 -o -br addr produced no output, so
  ''.split('\n') yielded [''].

Signed-off-by: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
---
 tools/power/pm-graph/sleepgraph.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/power/pm-graph/sleepgraph.py b/tools/power/pm-graph/sleepgraph.py
index c8bc3bed3f5a..4909d41f95b9 100755
--- a/tools/power/pm-graph/sleepgraph.py
+++ b/tools/power/pm-graph/sleepgraph.py
@@ -1112,7 +1112,7 @@ class SystemValues:
 			except:
 				return 'iptoolcrash'
 			for line in info.split('\n'):
-				if line[0] == 'e' and 'UP' in line:
+				if line and line[0] == 'e' and 'UP' in line:
 					return line.split()[0]
 			return 'nodevicefound'
 		return 'unknown'
-- 
2.43.0

