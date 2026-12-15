Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327388;
	b=V616ZXeD20rVA+29TrFrenF/6NSm/M5bxsubQCxbIS8UZzCiJRDAk138Wnw85XDR1dT+
	 kRwYMt8BsvNbJkOk3a6QHuiSrp/GUlDt4iOxYuIQ9nCREfL9OmbMbCPJm7xD2JXo0PhRX
	 2cTo0pY99zEOzsuJyf67GlAohoAcnkH5QO393eoeg/z2V4GsoOry1+1iiZbyIwlxsOF0h
	 9lwF1jC5YPAgu0JlH+McNT5ohpa/M7ngmgcqEgkjY3cfG2CY9fSspXXeuV+0xnt5v4W9d
	 9klYDg/qcTtScZupk1gijndaN2hoAdy2aG1eakP01h5r/teP6vXFUeaY7kf2Lz1dLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
	b=SMMb0/0pR/l+0PJBaNSQDcRq7HgZrtphzyjD5w+u4dv3kTZxt/8D711Eyn6/RHsdq/Ch
	 doy6ePfzhlD0aHiK9xDqpgw8JGaicbqmfW8GwTKse8nhm0sxZM9R7VbNZUl0nmTjrZpft
	 pN3z1GFqTHARl06jANQT/M+YPV5WthAvJxMkcEpZklKJV0OLNL/8uQHWLV0ejadAQAQoU
	 4ymVkp+C5LbdCShLLrQwNFCcrmzlGOqBt6zhntdUzED/eTtRzBzXTIH8C+SXvnkht50WI
	 4KBl3ccXjzcoLaIjnKjirdHPJSdlqYXmebjco/45Uy4vEv9LfeWK/9PXwksAFqMA0pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=noZKHlBB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blDtjkxT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF86606A33F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF86606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=noZKHlBB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blDtjkxT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nPT71749267
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=MSyJPjq5OR+
	Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=; b=noZKHlBB8xYBZpMmwgoi4+dbF62
	UnX4PfyI8TBWDCEArwfJwiM6mrQIPwQh8st4oNjRelccgxNz+2bVogkrOScWsH9k
	yUWIKI6uN2ols4moFZo3w2gDJpItCVc+Cm1+XrzOCd49MIrgBi7GzBW1PLEJw/dm
	wDwLpUptCkLVcsFmXjanPvOhtayePr0Ntd7rAGOBKTyMUONA/xlkSvDqo7Hx2Noy
	cpBBsyVbutaQhp3kKuTxTPkhknCuIpze8ldu9i92S1XWhY/n2Tq4h/wXeG0N6q+X
	/xdYcbIXbVxll4b9OHFZbXbHEkL3cl20OwPidGAb/IHfl1Qr9t2Heqsa8WQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0qfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:26 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dd642509so12646386d6.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327386; x=1797932186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
        b=blDtjkxTdvUDzIKKw9W9ccrZPT1y3qXnELfTDDrGhNFiaDwtcTt8rBmMok8m7U5jjX
         SJ+tQ8xrnZjw7pGj299Q8glmYfHtSstflvH0jXxTDs8Z0LBfrGst3CAPjDHms1fAb99B
         7hlXzQOh/3/BU9VgITOkrchnVxvobHwCxxcL9N0X7WHhu4r/VIzUqEY0RXMOYLV4W7aP
         6owds/szObDlj1UcFFRN3GniKRtdbWsbHA9UsGMvz0UGjUoLn4y3oCNyjNQIsDCCc+6J
         ij/lxJAF2EibPfpLyAJ55KReS4cmGvc5gpdvBlDx3iP4djf6g3yTIuXQ4eKHYeGBNhr0
         KhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327386; x=1797932186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
        b=mkUj8VtOQwZaEdguYUJYLfsGcKf27+Xp5AiBZW81ZvaRVmtwXZVi0soJXn0oszMolm
         EQPbA5WIFYGdAf/YiNM+ywTuUya8MCZ6hZC2kzKC4/yxHLFMjxpgmB8CZU/F+RpEReIX
         +1hQvLMmZ2o1kpTA+gfJTDFSbjjXe0hZR8lpqJxsJW/ZWRvFTqC5YCxHZRAGrZZ1Aq5Q
         xMSm+bkiZ2dkX1sZylBs/YewvVahVQ/6qHldKO+pJ5+UCmY9hKGC/WcKm5L9lVKRawwO
         wAb7b7+Zx3ogunxmtrr7/AtbttXa8KjRaKfxCYQi5lRR8VqvArzjxK6AN4a8jlj2K1Jb
         aHAQ==
X-Forwarded-Encrypted: i=1; AL+hErHqUO5yzKrmELHl3zLiO6+fSBOORyE3TiiG/jOX9+WqWxle0Jq1aJcFN9AvAdlNDnNnQrakENE/Iw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PFCDmZCLG1GekEUlbk8Vb+qmEFWTyDCGhy2hqRKanQ4AZGtfm
	rCd3hC0jK4xqRCRXXRcrxe19UcuAAObacnDhMu3QO6iYBbxmwDfYju9aHFBCYQyK9e5437Yfx1e
	k3z1Fvi6AVT1VGyd2zXj1d8Cx/qUh6JTc3IlB2teHhutAfqauA7xVPZE1E75amg==
X-Gm-Gg: AZFdTZezXk61Q94FIfNw1XmJ+aak/58eotNKVWrYnXpjOvrQXLz1FM8eeE2l5ALbDkC
	BqBzVDmuN+4eoBKLhT8tmBfZcre09VC0ZBpdt/hTvE5+vEWdLuj6eJewyBjw3TjgTFmjmMK3kxu
	oSp6Q1adiGyEOe7RdlLgNJvJG+WELgcyx+4dWSnZbGlSZlX/CfebH2xSdWnq6/1INSsRQB8dr5Y
	U/k8opdk0U5aylFtnfb4Fv8CjUsz0VkEK67i3h8wou42KkVKLXsiUUdivfxaObH1Igj52W45Er4
	Ez0xYSvWwbIU6y7L0fVWZDP5LWU9lcJWPz7JE+gtQzverP2V+ipJvMOQtJe1bSWq1AfAm+I8T1w
	LofuDR8TnYU8cY/pyRh6G8c4fkfxIARf0cIhZ1OZYuupdYhyTFVZrhVXIPSSIB5MfUuLwqckuGQ
	==
X-Received: by 2002:a05:622a:7915:20b0:560:2217:32e4 with SMTP id d75a77b69052e-5602217379fmr88837851cf.0.1797327385606;
        Tue, 15 Dec 2026 01:36:25 -0800 (PST)
X-Received: by 2002:a05:622a:7915:20b0:560:2217:32e4 with SMTP id d75a77b69052e-5602217379fmr88837641cf.0.1797327385077;
        Tue, 15 Dec 2026 01:36:25 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d72bbsm37022966b.83.2026.12.15.01.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:36:24 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 2/2] interconnect: core: Make set() optional for providers with commit()
Date: Tue, 15 Dec 2026 11:36:20 +0200
Message-Id: <20261215093620.3244788-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8M12UMCAETdP
 183o5KSxrE2NeGO7QjRByQ+KK39mM+v7hBktvBsAb+sy5iJrio+GWTyUwX32PW0B2TN0W3ZFtmD
 qmUrXtEXnHxeGYlTVYcA6LSKWdNYOfQ=
X-Proofpoint-GUID: NGPe1dSpgeKLCMPPEuFwXh2qUq8_k9EH
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210a1a cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=j1NOThVipn67cEkSngcA:9 a=O8hF6Hzn-FEA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXyTMOCx8ctXLg
 xZSCXcbBBcN63ot5FaA/8E2XIxMIH/VCYdqzH5LbSnMXe9IizZiX6zlz+WqEFIb1vnm5CyITtnq
 oa1BnLtsd0yDhkCPtaCDsSR/fWBjc0qXcoSsVjwMC+jZ8xHVCWmgtwjuqj3ZtfdLSvMzY6EAH3/
 248x4DzEwZOgCcq13+TTo8xOtaAZEgRo4LFTcepCN7Wy+gIiel9z8XVMi+/o/astp6aDTsjdLof
 6cl/j2q5vrVaFhBasx8gmoNIwnLJrlPUnQ7lgyHWDI6NW5oIXD2Rtk6Pwe41XRnBEuUM+yOKJuZ
 lpD+uwqdwcpEQWpIEfrmNIfsdVCweVkFJi5YwWRb68/6L+rhy2lxMrBpu7giBZxlA99/ZZwBZZN
 //rqOHfL8aNVzNwPqwO2SNUJrokZoN4jh+OERRyCvgdKx8RF9XQKwvtiIijMkKhpRpNYNwnfLrW
 eGfjxvnjW38MEM0hlWw==
X-Proofpoint-ORIG-GUID: NGPe1dSpgeKLCMPPEuFwXh2qUq8_k9EH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

A provider that applies its state in commit() has nothing to do in
set(). Allow such a provider to leave set() unset instead of adding an
empty stub. icc_provider_init() warns only when both set() and
commit() are missing. icc_node_add() marks the provider for commit()
also when set() is missing.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/core.c           | 10 ++++++----
 include/linux/interconnect-provider.h |  2 +-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 4a88c8c298e2..4cc19f033224 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -304,7 +304,10 @@ static int aggregate_requests(struct icc_node *node)
 
 static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
 {
-	int ret = p->set(src, dst);
+	int ret = 0;
+
+	if (p->set)
+		ret = p->set(src, dst);
 
 	if (!ret && p->commit)
 		p->commit_pending = true;
@@ -1193,8 +1196,7 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
 		if (provider->aggregate)
 			provider->aggregate(node, 0, node->init_avg, node->init_peak,
 					    &node->avg_bw, &node->peak_bw);
-		if (provider->set)
-			icc_provider_set(provider, node, node);
+		icc_provider_set(provider, node, node);
 	}
 
 	if (commit) {
@@ -1257,7 +1259,7 @@ EXPORT_SYMBOL_GPL(icc_nodes_remove);
  */
 void icc_provider_init(struct icc_provider *provider)
 {
-	WARN_ON(!provider->set);
+	WARN_ON(!provider->set && !provider->commit);
 
 	INIT_LIST_HEAD(&provider->nodes);
 }
diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
index c8034cfc1abb..523fc52f9e47 100644
--- a/include/linux/interconnect-provider.h
+++ b/include/linux/interconnect-provider.h
@@ -45,7 +45,7 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
  *
  * @provider_list: list of the registered interconnect providers
  * @nodes: internal list of the interconnect provider nodes
- * @set: pointer to device specific set operation function
+ * @set: pointer to device specific set operation function (optional if @commit is set)
  * @commit: pointer to device specific function that applies the state recorded by @set, called
  *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
  *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
-- 
2.34.1

