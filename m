Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822747;
	b=AgLORNuKVHfgOZIjn3t9kdXJzVbN47xS9wZxjfmCbNFnZjWRgf/fbU7pzK8WhI/PorL+
	 qhLAquwTE68V2cOkTcrmsDWEmdMT/nsP0fx52bBTkF4zyWAA5YpC0lBND2dFp5v9SlQ1L
	 Jh33iL+lZONjS07WLzETEd+VmeVfG0hfUtJzhT/lolvROgVT8CF3eCfqJvtxIAAXyHmZV
	 01irg5igtJh4vC6ESAZTtlCAyPLVmLd36omhpfb0Tyl/grRj6WEgmOSoPJeMTEFHHt9JR
	 P1TGcsPCMibcaCieOJ99k1TIqGfs4uT96mAYpSQ2OKvXHJ+Rboeg1kjvhzLxNjkjkJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
	b=Ldzf5XGQx48U4XgddW1Z/90wDkq3dTSNgyY+utOIJ7ztKgW2nrUy7hHHDf82v+W98uLc
	 j0hDnVF2tlfiKw0GacjFq0e2O/qp2niNG1p44QzJccFL1/c1QWeJNWeLzntjhOPen6LH9
	 H9GpiU6doZx+knGiPVxAdEA9/P+WuIIGaHQip0TPEDVAcE1XHTDy0EuRHDhKP33CIsFqZ
	 RoRet1juZG9dF0OSLSetzHCgnr3Kn9J/kpvWcnkdHEabD7vYfp8PmKxV6zuJOj+n3Di9W
	 B6D/1o4N99rd4uFq58QKRk87H2WdPMFRUCqBdwa1JQSE2KnzWXUUiUEH85NbG2jbr5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCDrHt4J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D851606A682
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D851606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4Mp5HZH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCDrHt4J
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASM6t1498668
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 13:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=caFirnzwvm0
	UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=; b=h4Mp5HZH9YpTxez3bVz4AT6OUkX
	N6O1ZhbxxH58oztRZSvw2MPTAq9GVkbXqZ0532R+y5R7t3H8sZk4WrxPci4DEyKq
	svVwCEzk0ZX1WRqxYf7R15KgNR08Qi24z5gKEYodZBYFeo5HOfPqwN3yol0g80sF
	29jSjm6t6vhWvlMj8P7G0980xZjUWAt1usC1kfdeuRaKqMihonpNJTRjBbNnm0jo
	swYQOb/CAdQt0Uz5U4+epaao1XPlPbaDqfRfj6MDMOBjrwSZyn9oKOq2ktQbc1f7
	XVjZtwNThASQufGAzU3b3ShYqg2ptCIlO/NLomwCfcS99VLzjsJd/+z4HmQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1brdb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 13:25:45 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55bb7f70b06so31110351cf.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822745; x=1797427545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=SCDrHt4Jn8C5+bH80hfFndZNvFMJwIuBs1wYRZBQL99m//4M8+x/FhivNbkcej7vGc
         skV3lu/yU+gSbPP8JtUBRVVzaFAkpmHlwVf7T0WiTjXwM9Fkkxci+jKMgtgQD5LO01PA
         mefxqKesz9mps3uCzPalA2KNIRBeduO43doxF2Ahfg8kmuMLZEUQTTSL+xQjbwrp/1Uv
         VZyGxWinXeTf9NT6HJ+fKX+6VnXI4/2owj+ZwARLSguOa+8gKn9RiDtZrdml8nATo8uX
         i3hLzKUm0R+X1QzDliIChxU8Rp25/QssWX+52bzLDW0rA930sYnRcHDLmjM7uFlzHClC
         LlEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822745; x=1797427545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=caFirnzwvm0UkA6+Ai4psd4Ptok9oeMfTTMA7ZcFy8I=;
        b=yLvLwTEF+glU/cy4CNCMjIMMQoHBDn/iKeK9BnAax+VnV5nARp8n4bAOxtKozXVgsL
         jW8tsJlDVDktrozKaUi5v1otTSa/1v0NNcjAu2LHiKdvtLTRCwHkHd+WQtvTsjxdPdnA
         GA0C7wNu68slbiQKfYXnI7R5qJexKO6zLGgXUr5ynGi+sF2YCtPovXwc3uwUcdYiQFH8
         hbAuEtLNzJLKMeuREYrIZKCUmEjK9msL64NwTdZO9gtbmpPvqciAV8pyxyOTscDLsN9z
         0eFWyEh0NPo0iiIYev8wWsDNfjh4lsgzRtl4PASs3XI36WmQqlLBMuV8Kc0TExHUEe1g
         91jQ==
X-Forwarded-Encrypted: i=1; AL+hErEyBYKGSHjy6ZAikJ8kI4JJfSf5xAm60Mp4FEUz9v2Kgsz2SYN4VsS4GXsFXJIG72RYqYWC7oe6Jw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/AgKbbpaXobKGxycb6FyPg7uWfiTehWYfAXgKCQpqG5zGIEZwu
	vtVpbpdLENRuhw8WN/5WO9sxoMm3tEKNkXVt4p7ELzbqdRa8oQuoibHdn1UIu6ywR9xZtu/IYjm
	Pq1Sym+9usHGVq+3ntaDpxt/1KYAo2b+sFWA2icVA1rK+Zt2Wr/XDXxKfO0TO+A==
X-Gm-Gg: AZFdTZcBGGR+Bm3NlFnKwzcAh2+LR7JuKLmFot6bQRFsJNjGIltMAOKj2B0c7pGJALj
	MCbH9+S2BDozkMOpBB3v00SJoG0Ul2ILjt770X4sP30lPt2qfC+SrglPwWA7nWQF14nD+bDALzc
	7BEiO1Wq3cb3bmfBtYGfexa6u/Q5lBgsXlFRi7ykKOiW1PwL5vn3PYOWKzKUZOj7Wp8PwCK8U6B
	rPcTAhHqQYnxz7faTr6WGc4R0J6LWbjN+uizSKQpVXHPzQqKBsCS/3PceitD+VvS6M5Wlf8b1LF
	I1QwDVEDKqroumCWQAuMy+27o1MUPj3meTzwvL/HLarF40X2Xk+s5v+4tKpk9WrmoIf1oagfNfU
	i0mufj95bp8TDIz04F+dCfzHDH5VOA106Dq8j6Pk7R+pd+13yA/yubdffVIzLeRk/ngfppxuYTz
	7pcskk84IkUqwWcuPHDiXcPFqIQLOaBZE=
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799891cf.26.1796822744469;
        Wed, 09 Dec 2026 05:25:44 -0800 (PST)
X-Received: by 2002:ac8:5e12:0:b0:536:54b3:157 with SMTP id d75a77b69052e-55e67b61967mr89799481cf.26.1796822743851;
        Wed, 09 Dec 2026 05:25:43 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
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
Subject: [PATCH 1/2] driver core: Fix race between sync_list flush and driver cleanup
Date: Wed,  9 Dec 2026 14:25:24 +0100
Message-ID: <20261209132530.168320-2-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: EWNfrfgbz9c1pKr4rgi5ZZ8FbrOHGBdW
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1956d9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=a0YK67629HgDkHqZEj8A:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX2uKyzDHCQ+Io
 lNarLScaHQP3Zy9+Kysqs7fyDp2U8FRB4ApDPvooUz/JA8z24gkoQDObH1XEl0/TYA4ftNrbsm+
 cb4jlNdK0tlucua403u6E8cTy7mPRW1JeMx8s2Qut3hlzPX5FeYtZL1DtGi0J1KHdWpjlL+dcWo
 t8iygM9Iy113xbSDTqSrbyKMjts1RYofQakoUxgUfvEBnQC0rjJq1yh4plyTPkEUUpalcaaK9cE
 gNsBmkEAYqgdVbs81kmTOAI0BZccrIxT9neVf7cTS7SjOgKIDRIG4wEaztVgFKWY9T8GB12JR11
 LMnWpwGOsigs/Q1M5Fsj9Y+bBPzx9LgZ/K2QE1h5kPDGMSv1YeNgmenn8//emxjCohhvUeAUbrw
 q7g0Z2DdCROOSm8e+lP2L3yjEBtz+V9/j0JwNchBQyOzEjjgF9m/Gwkus89q1DFdEYPLziOEohg
 gpviV7ZCvSknN8MkumQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX1Jg8CuNlrSON
 93oUV+UZqDvr7jqUpVEuquSVB7PtauCRJLnidDk4NcuH7PWlUJHzJAsEVFSVVGj0camBx124a8z
 6IbwSZpj43MnRTLkGAUXQFRoeSFSXuU=
X-Proofpoint-GUID: EWNfrfgbz9c1pKr4rgi5ZZ8FbrOHGBdW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

The device_links_flush_sync_list() operates on the transient sync_list and
without holding the device_links_lock. In parallel, it's perfectly possible
that device_links_driver_cleanup() unlinks a device from the transient
sync_list, while the flusher may be iterating over it, because the
dev->links.defer_sync node is being used for both the deferred_sync list
and the transient sync_list.

In this scenario, the flusher would typically fail to drop the reference to
the device that was bumped earlier by __device_links_queue_sync_state().
More importantly, if the unlinked device happens to be the entry that the
flusher has already cached as the next one, the transient list would become
corrupted, leading to even worse problems.

Let's fix this by removing a device only if it's on the deferred_sync list
in device_links_driver_cleanup().

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..ff64fa20b693 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1565,6 +1565,7 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
+	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1587,7 +1588,17 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	list_del_init(&dev->links.defer_sync);
+	/*
+	 * If the device is on a transient sync_list leave it there to be
+	 * processed later on, but delete it from the deferred_sync list.
+	 */
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
-- 
2.43.0

