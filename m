Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316705;
	b=QIvT01DBltwH/hGnJP3hacDrwPlALpyevlF9cyZp38Cn4rl2vIpEJEHzNhH4qa4bahrt
	 tM/7GtHFTtcFlnb7RV8JGP3k5e9EfIntqYl/xK2/4hqGR9nvPH95KJE3Ytby+Rg3ll78T
	 AZx/G4a7nhQCK2civmSjZ8YxGafnYvJVJ48yJalOb9hcSbkOr1Umm/qgJP9iISHAme4q4
	 n6fftrZX7THdqDc00DaUNF0BY4pSpYo8OHyubFwYUqf1e4m0IsUc9y3gB+ten+diGLY5V
	 u4P0Qr6gK+7VAmZU0KhB25SjTzsiExmpRPSg3ZZJtHXr2aQjk+yGwZdxvr1tu/IQTgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
	b=MTwZFpYYQ6u11WEMk8MRHp5MOJUcEAoMPTKKClXCuSILeH0N+KW9kVkPdNoKeoFjyuxJ
	 fr+LLdplMrxx/VjpR73nFG13TXIG6al5FfxBry/sg1Qc8RoYv9jXrC7GSf+Dr5U8pglUo
	 0nQVdNVX2wVLUIhN6sYMvm1SvGE16KQv2cGGy1KFzkczSAsbWkaoAUpC6Yd/2En0aZSIQ
	 ThTiM1PkgJdkt5KeluOP11dS/SaqkbR1s2M9xl7v6Qa8EJncYeIsaDQEKAnZopP8TzLEw
	 zrWGv5EcSrSnGkhc5TsrIemoxzKr9w+Wz8nU+qoximX9aMTL/26NM5rt4nxJOxFSXKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LL3/757W";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrWolJ3u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAEE606A32C
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 16:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAEE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LL3/757W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrWolJ3u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fn7ZA1839002
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 16:51:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmK
	U6/5SREU=; b=LL3/757WpYep0mrX6l2MBIdKNh5QZDLPOJ+F+Cczv/psmE9MFyy
	C17SjlsfyA+RrE150ISVc7UtMFzDhgFCSW7Xi0CVVoh+r2Pn2GkorLvNnHOi6Yjm
	pdPlV2YpgGssCBPZ8A1y9XqUbh/xLGQ8N26ZwBC/8cS6e8MDNtbyAVamreVYPi2N
	RNuQXhIFYlzkbmtWrv4ZhuvR4b31kPpA+r5ODq3vOR+ebmXXdOOfeYAD7iLO5ocO
	kQTBuZ5jGeszsVJVICgs7Fno4a5HWGV7hO9gwzRK16cjq3fD17WWa1EYLCgH2fh8
	JChJtUbKv6gkzPfQkMfp5E/HM/TuoaFH7HQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdumcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 16:51:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f33438950so2511204885a.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 08:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316703; x=1796921503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=NrWolJ3uOWASfAJGoLX1QR12XSok3vk4bsITPkkVr+zV63SQcJ82EHk3LkzrTq3c/g
         aqK356oxmtWPko7f63YeowZsphzeR7i2jg8/l009k+jQRGt1J3wV1dLKRzIVbL9OskFT
         bO6ZAwGPi7LVdGKNWJDGHx5Uuw0GPcLfqcI5y3BgyLME2jtigvwLYS9Ys31gjeVXOSAj
         WOxewYka5oxmXNg+LPErtvb4kCxThS0R7S81O4GIqdm/E8nFdNDhUmjhiD8BoRJv4ZRi
         5JNxoKCrrmHb+qzQ04nj36wj+pC+1iCJizluJf3pNq4xO1+T6MIMUjZhfuG41EwyVbvO
         qb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316703; x=1796921503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hH751GR0NbvjCF1JTjrhvZTtDEQIH8fzMmKU6/5SREU=;
        b=CUgNvb9AVwUFoIw8NbMS+AZzHQO3cp7e+az1Qhob45YbnYZqtEO9rhDMxXMFCWjgsu
         V9t5bd0CaTkmhKtUvSUnHL6mS3YamjSbU0YHC8poI5SGukHhMIj+uSFidaSXY3eewLpQ
         AQvsPFTfHRp66imnyPaOmGOegoC47fAPdPg5br+2o9f0dkEKlFuu0wdQ2oPP5up8f6b4
         CHukFcaBCLR8XPBxS4LtG18+LZ8KbpQ85MXAijrfbP1ZgQE3t/GfYCGC4bHCAtMSd4/O
         OQFErYwg1X+svuXu8CDd42KOVZJLSZ535lpjDljcuZ3uh4oEou9ao9KZqRebP8hOfZ4Z
         rFFQ==
X-Forwarded-Encrypted: i=1; AL+hErFqNL4v1E6nzzpjN9/toML2RQE2Z7kKEmSYpRd8iK/LN1JCGHw6l8RVJ2v4O5oEH8PZJOrrERXelQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+pow9eTk58rnXwYId53p/dttqLsc9qN8cTsCHHv9E9+XtoJ2gv
	QHzCJhlViHrhXRaqRwPECT1nnaPBlDjr1vxU9dN+9146xgXrwrJrTeBsrnCZ5M5ZW+ZFpxVCfjI
	rfHEs3RojuP3yunl52r65e8unIrfI645GFTt4/f/uKguDmBYI//yNQ0IGSmPAcQ==
X-Gm-Gg: AZFdTZecIfQm5d7O4LrYx5R6ZoXczJyxRqUjS0U29vrW6a90czJZhD5MOwOyD0o2wmP
	jjV9AEpUdrYca8QZ9UtdkbJ5QzDfaSsXE6gIuHbp1kUiZUkb1PDP0ffnH4U51LjIcSUtRYOQsL9
	Vqc3ZNswuITCngVQ3JQTZNzpqz45xVJhGG3rcUdGI6omaYW3KRxiImme67zb55euD3CBm/t18Md
	Hh/gPIQ8ykBIuxqXiH1ACdOgHtpbLkj8XDA1vfY4ggN8Pldj55DeN4Uv7nrO+pk+xP7pV+HKQXv
	RGtTUq0ALoJDqcVQrd6WQO07aMN/HDX3v8z/fJMWfuxDcFSLu8sdzYQu/QhAqQc9Evdin0k5ejS
	mfB1fWYLpFrImnm/iWXsqXiI7AFaATRhpiE/ou7kh5jC5uufR4n2mFfD6cqx2GHTBtj367Pd5NM
	Igmz7y+orjH5GAdg53HAU5qjWeGoG6Fxk=
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005481085a.32.1796316702659;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:949:7270:a7fd with SMTP id af79cd13be357-949ba99424amr8005476285a.32.1796316702142;
        Thu, 03 Dec 2026 08:51:42 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3804eesm2994066b.13.2026.12.03.08.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:51:41 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] driver core: Fix potential use-after-free for devs in deferred_sync list
Date: Thu,  3 Dec 2026 17:51:32 +0100
Message-ID: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: gjhS-CCuvjCv85nXq-J1cEhk5k3uX1ZP
X-Proofpoint-GUID: gjhS-CCuvjCv85nXq-J1cEhk5k3uX1ZP
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b119e1f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=inQTvom55eQ5NzjN4NoA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX/AiwCKLgLvZC
 0wBI2niyhx9gxeLD4pOPCE+X1mWXhAKYFBA9EJ6zlgUusvFpbixM/VCEb6X/L7rsKIX/zrUVcYJ
 EHW+XD+RWP5GSSNqvhGOGS1E8QK6T8M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX17Udst298sS6
 Gy0cM8dHUgFgUa1+4S2WXmmtXGtpUaR1vANKbgeD0XP2EjC6O+ImNP6SCJUx60+EGXhgr6oAmls
 UVLpiDcSDRgeTFuBthS7E9i7HXkHiXKisDWvH5A3EcBzy5TyUdxMwyXYz3TaoKImhmtVLAFCLx6
 Dwobw1bp0AGT3NTdD69kKhMsn4ccbm945D+9bq1ua0JRXl2uoc/Jz7MdFcGS+NE/MAmEOksZ4ta
 9hOWXCCD5VPTaqlWQzv0UvLLF7OfzhL/uHK3Ux0zCM6by65CV4zk+CSaSAmTlmnu7Bmd2/5DDx3
 fGBVltw0Kvic44Ap5IAxT8Pq2ARcHF3HlWjHBw6wboB0r4N80iDuZXeLqqYwakg5fvkxRchTJYy
 Sh3Te4fzy1mZZ0NrhcH71gZtwbyojxVkTZf6XkI9x/0YP1oa3InsQfK/GDpzOOTlNViY2prpMb4
 Gw/Shy+t7uS1fMovuRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

In case sync_state has been temporarily paused, a supplier device may be put
on the deferred_sync list to be handled when sync_state is resumed. The
device could be removed before that happens, which would lead to a
use-after-free.

Fix this by holding a reference to the device while it's on deferred_sync
list. Let's drop the reference when it's removed from the list in
device_links_supplier_sync_state_resume() or from
device_links_driver_cleanup().

Now as dev->links.defer_sync is shared between deferred_sync and the
transient lists used to call sync_state, the two cases can't easily be
distinguished when deciding who owns the reference for the device. Let's
therefore add a separate list node, links.sync_list, for the transient
lists, so each node and its reference have a single owner.

Note that, the put_device() calls are done outside device_links_lock to
prevent a potential deadlock, in case it triggers the release path to run
for the device.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Move the calls to put_device() outside of device_links_lock. Sashiko.

---
 drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
 include/linux/device.h |  2 ++
 2 files changed, 31 insertions(+), 15 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..1c394714d6b1 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(struct device *dev,
 	 */
 	dev_set_state_synced(dev);
 
-	if (WARN_ON(!list_empty(&dev->links.defer_sync)))
+	if (WARN_ON(!list_empty(&dev->links.sync_list)))
 		return;
 
 	get_device(dev);
-	list_add_tail(&dev->links.defer_sync, list);
+	list_add_tail(&dev->links.sync_list, list);
 }
 
 /**
@@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct list_head *list,
 {
 	struct device *dev, *tmp;
 
-	list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
-		list_del_init(&dev->links.defer_sync);
+	list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
+		list_del_init(&dev->links.sync_list);
 
 		if (dev != dont_lock_dev)
 			device_lock(dev);
@@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
 
 void device_links_supplier_sync_state_resume(void)
 {
-	struct device *dev, *tmp;
+	struct device *dev;
 	LIST_HEAD(sync_list);
 
 	device_links_write_lock();
@@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(void)
 		goto out;
 	}
 	defer_sync_state_count--;
-	if (defer_sync_state_count)
-		goto out;
 
-	list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sync) {
-		/*
-		 * Delete from deferred_sync list before queuing it to
-		 * sync_list because defer_sync is used for both lists.
-		 */
+	 /* Stop if sync_state got paused while unlocked. */
+	while (!defer_sync_state_count) {
+		dev = list_first_entry_or_null(&deferred_sync, struct device,
+					       links.defer_sync);
+		if (!dev)
+			break;
+
 		list_del_init(&dev->links.defer_sync);
 		__device_links_queue_sync_state(dev, &sync_list);
+
+		device_links_write_unlock();
+		put_device(dev);
+		device_links_write_lock();
 	}
 out:
 	device_links_write_unlock();
@@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
 
 static void __device_links_supplier_defer_sync(struct device *sup)
 {
-	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup))
+	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)) {
+		get_device(sup);
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
+	}
 }
 
 static void device_link_drop_managed(struct device_link *link)
@@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	bool put = false;
 
 	device_links_write_lock();
 
@@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	if (!list_empty(&dev->links.defer_sync)) {
+		list_del_init(&dev->links.defer_sync);
+		put = true;
+	}
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
+
+	if (put)
+		put_device(dev);
 }
 
 /**
@@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 	dev_warn(sup, "Timed out. Forcing sync_state()\n");
 	dev_set_state_synced(sup);
 	get_device(sup);
-	list_add_tail(&sup->links.defer_sync, data);
+	list_add_tail(&sup->links.sync_list, data);
 
 	return 0;
 }
@@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
 	INIT_LIST_HEAD(&dev->links.consumers);
 	INIT_LIST_HEAD(&dev->links.suppliers);
 	INIT_LIST_HEAD(&dev->links.defer_sync);
+	INIT_LIST_HEAD(&dev->links.sync_list);
 	dev->links.status = DL_DEV_NO_DRIVER;
 	dev_assign_dma_coherent(dev, dma_default_coherent);
 	swiotlb_dev_init(dev);
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..ba6879502b60 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -485,12 +485,14 @@ enum device_removable {
  * @suppliers: List of links to supplier devices.
  * @consumers: List of links to consumer devices.
  * @defer_sync: Hook to global list of devices that have deferred sync_state.
+ * @sync_list: Hook to a transient list of devices queued for sync_state.
  * @status: Driver status information.
  */
 struct dev_links_info {
 	struct list_head suppliers;
 	struct list_head consumers;
 	struct list_head defer_sync;
+	struct list_head sync_list;
 	enum dl_dev_state status;
 };
 
-- 
2.43.0

