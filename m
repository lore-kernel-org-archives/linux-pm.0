Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822750;
	b=2fDmTpZ+3zox3OFQRto0fzw0KEnlTwI0QM0Wgt7M4hx9vFtTXczM8QPjPwIGDVpo+7oT
	 D1wGe8I6PDZTd5F8Zh3gKkEULywPmfXHqpqQBuwsutAP4cwYL/hU305G9q36WJ+wF1nGs
	 TVpYQYn7mQIfvLBV73x2HXTEGsL51seTCL7Y13NVTdKDycoNu1aDqwyTroM+zLU6DbTpU
	 So8TOW55tP+ok/w3PojNGcH2Q3+RZ8AFBvpS1e2xgvinDnzjk5hieUARR19QnX7W9gRE9
	 DA3Vp2zka1d7XNzD/4cs9Vo8fS4C9s/zZJR3ZysyqMuG7vzjTOuUqjA4pBlk9t+lTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
	b=ILZKQw5bKRs2zrHQpO0Aq2iO1pJK/r/EA8jTdEktYFCSwqCsZESFvN97OSO5cE5UYJDI
	 B5Fqf82rX7D3MyF8tYsR1lZkZI9fYG0EBBlA+2Hpdn4pNi2Onaq5LRdJ/xDcZOgfj9+cz
	 A+1BvDTDK8XuxCYDdTlYw2whH2iCZLPpB7KtAE8XYSTfYZhL/6DtTvtd4hFEcEP1en//i
	 hQxQLk/0JjJOlSl3CoUFFeJKEqDoqfnD794hLGZCU9COamSiTAAw020RY5AO3WPiHwWR2
	 yGMa4I3LMli7cCEWYAQYcELVU7YeXZbYdk3fKuRbGbuP8H5ZIUAZFsZ/iCt++o1aPmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kswtgyvh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5A9606A688
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5A9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kswtgyvh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT7Pi2235831
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 13:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kIP7DEniR5W
	jq9kCrROZzcsFI75UsQqtFu3RlMmPYew=; b=IqrRjzrPHAoqggljv8EARyyaBoX
	J/sT0SebgHHrKJry+yRbbMuMOdux+dAUNbUfJon1JtUpzoKW0C1imjZOcB9DC50m
	gV5XJURFMzAbihG5YTTDaMHUV2IK8JxOEgchC5wwp0F+L/1HmSbYms1jPvJLPIo5
	QLhqX3ia+3M0Xt/ZpUVlD0e4mAwBryc6LXveP9C3StkT4mygKOCl2Khlvps1zlKl
	p0/Y6Tpjy3ybccv5WjA2EzHM4WMiGmtiJauecJ06X/p1PWZARECKZaN8rH+AqxJr
	FamFfhQ8bxSxMnnx48QOJaBj4ViLaeJhtSW3dzjL1KRtWTfqmioelnQDE2A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjcsd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 13:25:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c13273dso16176651cf.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822748; x=1797427548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=kswtgyvhbeF3YvAAgVuDMHuAhyn/m0nAYO5aVLMqe6X7Zpkm7F1wHvR1efnPss6+cq
         23rqv5Lrrc2MdcWB5VwKfTKPKfuCNJ99OcmrKpaKy/iCEzQNEF/o0hHMs6oW8cHdRH2U
         ipVvdatPro04nmnR9qpYY1nXoA+DSaH3NOC5kHoctTapdk3js2dAUNbB+U0FtNqMHfOw
         hnhPdGoSrwYA+NabXny4/FCDcJ7mP4HVEE0S1o85iwNh/wWEbVnk3+sUkv9bIGfgoAh6
         21C0+NbT2/zpVqoNCAqilwuB+/3AMvSQB3JClkxdZ7kCSx+5xc0K0D3IvmL+RSI8JBjX
         +vSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822748; x=1797427548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=ocG8fajSKakzIh4HN/F0ej4WiAz0bJOQfUFXchW6jAdtaNc4Fpe8CWcnp8LKmHkvQ0
         wDLOtrOecDLX1QYzAWdYi4S8HYFaYlySHWIGWmX3mJyLlQORvp85rIreSg6B4f9vg1Zv
         7g5jCfelxpDYtPO3g+31xMTXqGRHryix+/7+6sqZgnjMEuRq+KforWSfNzsM+c8nTHQt
         NyrOl9EvUTvKbscLqYFw6B3NLCUeMm+jNzKz6i4U33xZCmTMz8GAhS95nw5VmuFDUdVn
         QYLtZnIEDsVNpxnYdUTuIpROVoeDsN8g4qopT7i66BaaHZjBBSm5IVK6LsBY3l2iLG4I
         8Yrg==
X-Forwarded-Encrypted: i=1; AL+hErHyAHmq2IbVcmfLjMxZx1ssqZJ1tcNfCKgHW+9S128676h8RMAn0xOTR71W82s+U/6SVDnb7DLkLA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tX3wt0OfclAM1A41cEr/LY0FI+WM9L0MsnD6a5pHxDLgQWTb9
	CY5UtT+51JBPQ5bXg82gWibykcWuMHEuENy8nr7vEfF4wz99uwn4km//XHr0kDHKiQKXN6KYqbY
	bc6Hjl8V7MZT6G4XDQ7yAQtUzCC+Uh8QXO7mR4xhpeR8qik8GM3TP9SfAt34b9A==
X-Gm-Gg: AZFdTZe19Ltw2rSW6MbH1XRg0pkMrqK+7k/9+WiCxoD2iDfWBB7ealXJP8jgqfXcp29
	smUAEDIQj4FfWhYztowV79lp/XD2QWOVfJiIWFryNajWOiqFyMXnMNoR0Y2445p0LZ3LP0aDHO5
	5wW5fykxzzAGbdoAzeh3d0ZDAgxS4XxhSz2uCfOfCMOZuQM+YucyAzif8DE9izS/iunT4zWWrX1
	nXwA8IbzD4NqMvJrR79QF7rwYn57QgPnCAIBmCjo23tNcljrq9tG78/ss4L8M0hgBcfihC8cu3H
	LegO65CL/Y33Ku9sk0VM/mN//3KzbSPcEIB3NGIl9Dnd+ldqJnd/oEUASUqp7HLAjnWUP8MHeeF
	XDENEbwGrN7cQmt8c/3wOEqrrJcFinH7MMMkzGYnV4lRUq6q6Fg/J6T6fD2gy58Zt7j6Mc4HSWF
	Tclu4Ni42b/G+O8Av2qX1Nze56blEKrKg=
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31134101cf.76.1796822747568;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31133611cf.76.1796822747004;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:46 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 2/2] driver core: Fix use-after-free for devs in the deferred_sync list
Date: Wed,  9 Dec 2026 14:25:25 +0100
Message-ID: <20261209132530.168320-3-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: gKBbihox7TYFHtOSmVKjnS8N_cSZEzMp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX97cReMt7g5Tq
 YjnNk7CmLzbL7Si4SiBHgcXPyM9L0GX/eznj5f4+jRzoi57zu+2ae2yY4nZTLKbHK6YOhqo8Xjd
 bVTDWZEvnoIIYSJA1vbI0JZ/+xtkfV0=
X-Proofpoint-GUID: gKBbihox7TYFHtOSmVKjnS8N_cSZEzMp
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1956dc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NmvYfOb7eQr4MIvXuioA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXwc87j7EEs/Dz
 GT/D1xL96D8AWTBK8fyiQDz8+cdO+5hZDKdC5maT/zbv3crKTq1tRpJJtq+112RDVw5XCio20fs
 HV0xcKo2AJmItDYnwl1ZQ6u5BIzNOwcdObNSVZKGKxqkx0epcmcY2qewal9pAJ5aszFoG4X2Ao/
 ajA2e6RDvxT0goOQ+TvkAoXsLatgNVAa6QylFS9UF+vEtP2fv66OzW+Ueswm5hiNG2S7nGKZ+0x
 iO1V9KyRzFpHx1jrgjKNFlC7gUeuW7r0R/OZt5nI76zqQHU3w7nMPaszIdzmsSBi+g7A9EdND0I
 9P2M9WsDA/5AAJXWvObA5NXBHRTPG0N0jmyPhTWvTfxJM9hCnglO4pZJ/veUEVOuD9LC3HSFu5w
 d87sZHOClEwnk3v+ihNF5pCF/fQRynW8QKOeFhOevO1YhmaV+o9L4JpjTfZ+JYBpy6xUhp4QHhl
 uF1SAMWahHbsaFScZWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

When sync_state is temporarily paused, a supplier device may be put on the
deferred_sync list to be handled later on when sync_state is resumed.
Before that happens the device could be removed and released, which would
leave a dangling pointer on the list and lead to a use-after-free.

Fix this by removing the device from the deferred_sync list in
device_links_purge(), which is before the device can be released.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Suggested-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index ff64fa20b693..b8ab198accba 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1304,6 +1304,18 @@ static void __device_links_supplier_defer_sync(struct device *sup)
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
 }
 
+static void device_links_remove_deferred_sync(struct device *dev)
+{
+	struct device *pos;
+
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+}
+
 static void device_link_drop_managed(struct device_link *link)
 {
 	link->flags &= ~DL_FLAG_MANAGED;
@@ -1565,7 +1577,6 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
-	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1588,17 +1599,7 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	/*
-	 * If the device is on a transient sync_list leave it there to be
-	 * processed later on, but delete it from the deferred_sync list.
-	 */
-	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
-		if (pos == dev) {
-			list_del_init(&dev->links.defer_sync);
-			break;
-		}
-	}
-
+	device_links_remove_deferred_sync(dev);
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1714,6 +1715,8 @@ static void device_links_purge(struct device *dev)
 	 */
 	device_links_write_lock();
 
+	device_links_remove_deferred_sync(dev);
+
 	list_for_each_entry_safe_reverse(link, ln, &dev->links.suppliers, c_node) {
 		WARN_ON(link->status == DL_STATE_ACTIVE);
 		__device_link_del(&link->kref);
-- 
2.43.0

