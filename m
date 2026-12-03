Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298669;
	b=A5X5D27YN6Ts50cHMFWAW4setdsYWYTycm1oXMWaW2BY9/3IeVlqwvrRcPx+4kKfmAkt
	 9PlbO6wKLhaUCZCS+CwyqovoheM4o1R6g8nY9g/ZeBp3baaX21i6eyqb0/ebML2gmq6ht
	 2IAA6AhKvSy2vKb6BSgs7ebOREbulogl30i/1coMcmOzQsPNrAVAgF1rumAIa8R2M5mbg
	 mo22iiAZREwtzmvwpzLGqrlqggCZPUaCDiKfFrhNpIZV/iHpBtoXQlATRKCQrjSp9DGwA
	 cS6dEWAQa0bvsVjHb/Tm36UynGG7Eul0tDxc52BIKpysh7Y5a9Sdxiw/4AV34HA3t0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
	b=N2Nfv99F4K6Axaj+hyyDUL8a7QwNshGT8pAn/0cZ6yFOOLv1rTu3aJIisjEwnDcZd3TL
	 EGo0o4vrZeSiaiOKsUsvUGrjtpjCOAP0Eft1SbNc3WvjdN8Qa2R2+VsvcUNGgvm2bYWov
	 1wltneiGXpy/OCYfiOjxoyI1THjMXmi1kF7etEgbjdJI9+dnRlBRzErWPGUTvv1voA1Rj
	 9FSnfaOzCFd7LSwV85RbSZ9UlExB3RbAvm4T9lDnMn3f1n2mcKNvYiEm+Lrsv9KMScYgB
	 CdMWjE+QTvnzSbg0q+6wWyhh9JLs0EolC8BrRGvrYEdlKBNHYonUSf+KiFYjyU2l2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H2z8jmFt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1yX+n5x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0058B606A32C
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 11:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0058B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H2z8jmFt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1yX+n5x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGAsn1683704
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 11:51:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2
	vaxqFhhI=; b=H2z8jmFtEpFlspx+wA1K/qqfbE+RwI7yCXkQd42lGj6ow3i0TG2
	TqPsMQhwoMm12kGtIYCmumcqblP3eVIUAmMGaRaFFf4f+5fAIT7uXISkoph7bC8g
	xyXip6yZ89Uu6obLCcsbPCPUUQ1UfCQTyQsFfL9nCIKHwP1KIYfIzAdMpJFBBLYB
	RzABWWcH51tIpsSQAa8otT4EUPHWILpYMLC4l7xd+lMyavwFhYC5G/h3RlBiF5CR
	P4qgYcL6aZ9Y1PUHODVDqyzWqs4vgUC0jo04H+5mtnNV6TWFYF3QKef46dFwGsiD
	Qe8IM45so07plEKEQ6crlPIe7igHST719pA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durdw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 11:51:07 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92114c39cadso264397456d6.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 03:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796298667; x=1796903467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
        b=h1yX+n5xQ/+wWGhf1xAjS0h9SDFBM93Nzc1tJCfnONLvBa/NeyqAkzDbzpTSmOJDof
         qLZ4/jliPqx+UuBO4RT882H5ooV28aar95F1dfwOoDKzGnGBe3naorptvtGrftrSghoU
         bdX7kO/k/s1fGeEZqxPvJWkU3sSqpFHg2YVq02Q3TnT2So5e5isUHriiY9TTfyjvsIwI
         4Be6p690Agei4HHFU9QI/EwoopAPj5aAeXTvRVbIKMGTjBs3xH0LO2xnJxQYfyoxi0pe
         xErhKhuyzhIqXEYjvLJQieHaCHJIPxe1gBqySNif5U/LY9M3kMUNU8nX5ncH70Bo8YsQ
         PPjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298667; x=1796903467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TL50zZn50Md1YY/0aLT3lyUTuP6ZW1im4G2vaxqFhhI=;
        b=w+qXyMdQeiDlwg2iSlLEURyCieJA5Qp7MR7ZNc+TZteLqYoLFwHPnIBCBgA1K/6kC3
         yb8jTz3XDLer9sDzCzIB6idWD6ox2hasDUk1hWjrw1MTNzEblBsdJLQZO9cpGT/BSfos
         x3FMUSutUtu2cYiNaopgG3AoEMMZkphloXn2Z3UyxXal+tOJx1QRkKdsT1KaXw4yjBd0
         x3ZNUHDHNhPc+h+9Lyqlf8xRXw2i5oO4MU7O3zFJZotA9+JIOw4DiJh2bpmARQcpiGQs
         kyAj96pF1f7LN2bStceY+tEoC4BJELFIKjmU3kvUQhKohFlhZYpfh3shlTF6U026lUwf
         Y6/w==
X-Forwarded-Encrypted: i=1; AL+hErHj0mSvk9rNdng3szltIGL6XcReQj706IcqEPwIpYLjCB7YZGO/Rdbi1iTrrVVF5MypyhqghgkK8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/UMNWGSrwYDCPpuHdsoeNp2deeXKoKM85CfXu52Fo23xrzVvEI
	g/F7W4uS42dAnUqKjLig4ewH8ITCCBEWfIWocHAFyiev0TO3Q/L5tRcTgN+PX0QwqQV1Ygze5rE
	wvbjZBpj6j/sUeM92OZ5n8+YjKgzI8OuksCyd00NjMvJ0Ew2IqfupBcJYywrhUA==
X-Gm-Gg: AZFdTZfKdNuUncf/FWLQC6Ku2qWAXmbQiPtrQp6BvWUA0Vx/MWOcvK2I+u3LIOTDZ8k
	8w/8Q4/V6Xd86UyT5KOjdMG2NR/JNv6kP+D5/xg2cmcN3W6CMPudzrUV/fknyBV65hpAw54JBVj
	EOuWcUB/kuD4av0/E1X5giTUYarDGBmahleloc5LGcZUijlRsXfRjecMnqbenSIK2tlSEr2qIUy
	jvcC12ZsdLesARsQvMSik+cX70ellAegi0hKjWjT5tWNFzDOvRq6JRnH2lBRaWhAKJequun/Fyi
	0o2CbANHk84pvnaApzDBL5AClZYusZSUtPAFsqJsVROw5zOoXxaFtmug3auahpNHe3FK0pYZVMS
	g2ApBN/DarLvQwqEhYCnGN/qlA/cJq1Q9hnOiqzE8e6ZBhEpiTPWzRvrFoAlr/OV3LKXrcIWm46
	lmbDrCplJMYYwi8vqNQusyHfVn3IkwA08=
X-Received: by 2002:a05:620a:258b:b0:93f:633b:ee13 with SMTP id af79cd13be357-949ba965a39mr7831823185a.28.1796298667187;
        Thu, 03 Dec 2026 03:51:07 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:93f:633b:ee13 with SMTP id af79cd13be357-949ba965a39mr7831819585a.28.1796298666654;
        Thu, 03 Dec 2026 03:51:06 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1447341366b.11.2026.12.03.03.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:51:05 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH] driver core: Fix potential use-after-free for devs in deferred_sync list
Date: Thu,  3 Dec 2026 12:50:53 +0100
Message-ID: <20261203115053.300760-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-GUID: Huc1bz-9jEli7GS0C_ZanmF953ptn6Qf
X-Proofpoint-ORIG-GUID: Huc1bz-9jEli7GS0C_ZanmF953ptn6Qf
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b1157ab cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=suWpT-ggreXudhtGGVgA:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX2V8MnlRmX7QB
 fcq7vDjVhL158b5PtPlszWJ4hEOt4bgEk2oS1GaEXB3zwS5R0VOXy166rmEN2KMRTM24N02lWTc
 lG3UrpoGY8lqdVFgVIV2pf6xVhzryL+OsowaMAaJMQ5lKVkBKB/DldUwEH+bUDSjTzIYgq+X5de
 /yBZJ3lYbmwGTCLB8r15iHjjmDEBzBi29m6zksnQCsJrpjWcRqmkh9+Koik4lFRydgju9XMoFAp
 wsBQQb1wruyN3twypusFjMgOdmVufUwWHVxpQ16/ZRh8t6Y3+Otp6eDKi9vjfxC/w4dg2NAK7XC
 3UaqTTDswrLhvW3mNAr9w9RkpYsgvt3xo6kwP9I1QfChGhHiOSNbAzlptPSeSjfua8d9SPLgvi5
 kJkB0BPjJiFmc35EWtkbBsLS92Mg7mBd8XKg+xMosoepynuvZH0EzKq7Akgvqh3b2Wa3NuiKux1
 IQTqD9VV/9lscBk4vAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfX/Kvd8RJRhI3v
 GDWp7CUxYw8gIpc24vlIL5PTktxn5MPZdjGqbxysXPiWPlsxdiEGlnTgo4s3LFBBG8lMg2Nb+JI
 vr/mGm4+js1m9jL7O2cu04ptK7pRAcQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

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

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c    | 25 ++++++++++++++-----------
 include/linux/device.h |  2 ++
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..693c5d645f83 100644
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
@@ -1278,12 +1278,9 @@ void device_links_supplier_sync_state_resume(void)
 		goto out;
 
 	list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_sync) {
-		/*
-		 * Delete from deferred_sync list before queuing it to
-		 * sync_list because defer_sync is used for both lists.
-		 */
 		list_del_init(&dev->links.defer_sync);
 		__device_links_queue_sync_state(dev, &sync_list);
+		put_device(dev);
 	}
 out:
 	device_links_write_unlock();
@@ -1300,8 +1297,10 @@ late_initcall(sync_state_resume_initcall);
 
 static void __device_links_supplier_defer_sync(struct device *sup)
 {
-	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup))
+	if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(sup)) {
+		get_device(sup);
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
+	}
 }
 
 static void device_link_drop_managed(struct device_link *link)
@@ -1587,7 +1586,10 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	if (!list_empty(&dev->links.defer_sync)) {
+		list_del_init(&dev->links.defer_sync);
+		put_device(dev);
+	}
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1867,7 +1869,7 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 	dev_warn(sup, "Timed out. Forcing sync_state()\n");
 	dev_set_state_synced(sup);
 	get_device(sup);
-	list_add_tail(&sup->links.defer_sync, data);
+	list_add_tail(&sup->links.sync_list, data);
 
 	return 0;
 }
@@ -3249,6 +3251,7 @@ void device_initialize(struct device *dev)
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

