Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933228;
	b=VXCt0cuqvN4297IcOi9bWciv6EaLvKS/ek+Yw7jPINeRN0Wzd0Pg2FToYhlssEkMOkeo
	 81gKKNJFgZK+pwL3TANyg8TsHVegkNxqGdykeNa1z6mwbFBKBIcLX+/bnEKhDSKPw7ypd
	 Xq52YVblRTEL8DA3w8UUW7CH1A9HIukacykwWDxCAWfcl909wE32J01+JYHWMHksH/+bl
	 XP5ukjJRC1ew8gb1vLgHxQ5ZEG9vc+iPc+4RdMMy1373T7Pfy02dHSSDOORDIXruuJ0cK
	 nLbmV/GbQN3NASPiHQgX0ESdTzhYPk0qY8Eel8C/AZs+C/hWGqIw59+PdMvLnJAoXrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ko64g1tc9fXUod0vVwqfeJEYSGAc4py7GDcgKLEsqKQ=;
	b=t5zi3xA1hJCf58YZuzTORmAEDhV1nNUGT2WiD3EaPUFZmWIGpuD1ek+K9ELdR/nP5wK+
	 g5jKud3RJ3WKLG/wAC0aBYRdwG2b8Vsjc3iBvksUBaZbNkGtZjF5NpnNms4Nd5YqcmDqU
	 k5ONfMydi6cPeHKMscU7sBS3YtHQAQnRfByfk9tb8EreVEPF1vUuCItmJbM4b4C720rVn
	 CBpCvdiCRmOBnpqK7kzJi35ourLTpg09hFjSdZthCE9Qs4gkbQp8OYj6lBzIgsVS58/V4
	 Qke2Fps2GflAYJBYAdSHRCq/ngHiuV3wYqv+Q3izRJXDrYrXeIZhHrIroy0EnF4kvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZbmXQU9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1GkGWoA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA766606A339
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 09:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA766606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZbmXQU9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1GkGWoA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9B8w21076250
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 09:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ko64g1tc9fXUod0vVwqfeJEYSGAc4py7GDc
	gKLEsqKQ=; b=AZbmXQU9lil2CDzqSMr/z2t3ma4lchrh7uOCA95dzSSvwADDzV8
	YfPBeGB9yc2RPjSUsBfsHNEDOfeWb6OVjWtWJ8/qovOCuYlOI8TaV73aCzSR741T
	xAyO4l8NH75T/Xhb8S7TKpWn21/hQ9Epx20bpProma0KEx+MAWrQ+H01sZ8UKyhF
	+2nsWDm8KOxSk7O1ByID9fOwmx9SSfMb3rUHzcJlmC7hOri0ol9K41Yp8gaomPar
	1ChsXMB14D1rk9w16cR8r179HjpdkegoYbPBjKJ80cOGawIrN1l/0y5C6Oy65VS0
	L9rYuCO4LAvQ5tnC2tBQ6bYJJKIzSZ62Idw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0uar1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 09:53:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9545d18b186so145050785a.2
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797933226; x=1798538026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ko64g1tc9fXUod0vVwqfeJEYSGAc4py7GDcgKLEsqKQ=;
        b=P1GkGWoACFVhU3LtCYSbQiVSp+JroS+215CbQLH03s0pxcrw+C4UCKfJ4twe4iaWbu
         Mv7p2KidEG43qL7P3eihwvcPQf2d7zNs+bBpuI9OBONHi59No1FvTsz3MgOQyGkqm0hr
         QIikUKP1xKevJ2E/byOrLQwKuL9VAhhluTghMrL0FAkOwBsPUL8qnfszCpfqK5o3lbh3
         06dHLyzyfd6cgvjm7OTpv+kefU3NMh1LXPh8hyFhCOvKupg+cr/nKtu9ttXHC5hAVfoN
         58Ei07GreesUWvYCvlUbbXnGG3Pm+Avq2l+AT1bUfqbOAECSLrsJjOPWeEJrOyEEY4V0
         lwoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933226; x=1798538026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko64g1tc9fXUod0vVwqfeJEYSGAc4py7GDcgKLEsqKQ=;
        b=aTcgx/hbLcWsIX2Yzu0QA4Vhid1jHj2NuWwAWs9V0bJOEZ9JFsmYthVthfIlUnIQ9r
         NBIwsiwohzHqaQUmXP/szP0jVUBE6NtAtVgP6O7Rb9wLau43yQU8+U0MCAtYq22uA/w6
         zO8U3jQJOmSlNLavecxAjv14o0Xg5t9rNJI/BUXHzV3fOadAMUndX2sew8Xz+3cgDsxW
         bzp9he3hZrn+dj9eQD7j7KeoOUwRtT7wlOtQH3MSqKEOZ4rhI/jqwnpSCmHVbbO+8kSG
         XiGjnaBQqFKoVKwfFVyhMOIfEzVvI+Nz3YVvtZxyVpaMjpJngg7K8qkAGYqf0pIwi+vs
         spCA==
X-Forwarded-Encrypted: i=1; AL+hErETk6Wnd0tMmT0WQSWjkhv1NKpjVV2+ATBEB53EdZvKJkYeHqEb3+0yOqaCw89bIlJkyfLQcrmcJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpRZIY6mvRccZD1UkTZiSWeEenGeXIlg0us1bkMLECGPSl2rQC
	vyx6VxRsvCB70j616FUBP2J8hGYb2U0DabGiDTzaC4wD/pTCD+sszpC5tWhBRzA7pDP+aLshZSw
	UedMNbSfhdhixO0E+WTeGGcNi3is1zXw80MoNP3Jyu65VongFwRyxLILQ85hQhbKlmxyfDg==
X-Gm-Gg: AZFdTZdt6bUR/AtnaRFDX8BKk0dEkxDXylLX65MtROAqd0ufdJZfQfHb1N6Ga/cbnnG
	adt3sGiyOd3ppMX7XeqbVrl60Prv2EoM/hAWg0YlZZ2EXgj6NdmFiygCuppslup7bskAzyjWOQS
	aIuunyKZAIkTdVzX8v6cdn9QeNRACBLmxOj6hu88B+YJ9k8Q81IogLwWLBwiukkcVKkO7WnZYDR
	nCl81Bs3vLWPjuN0Yie8MO9G/lgG+3o3QxoYdSTiWt+r/rFVL0yLPm59GkIgcxklWBjj1vdrdZ+
	womvkhZGIsgcqUmi9JKoRCfAxXIvYF3X5LmnjYk3niOtJOp8h7AQjH2vdTTyX2DcVyc+STjNDiw
	ZP178DjZ1ZHQztUniVoymW65gTKol37prjx+6IYxLJaFHWJYZlu2XjCqbFg46p20+j8pTgAwLeW
	uyeJUDVMDdEkAKdOo1
X-Received: by 2002:a05:620a:2408:20b0:956:2cd9:dd89 with SMTP id af79cd13be357-9562cd9df78mr156126985a.5.1797933225764;
        Tue, 22 Dec 2026 01:53:45 -0800 (PST)
X-Received: by 2002:a05:620a:2408:20b0:956:2cd9:dd89 with SMTP id af79cd13be357-9562cd9df78mr156125385a.5.1797933225363;
        Tue, 22 Dec 2026 01:53:45 -0800 (PST)
Received: from zenbook.box.freepro.com ([2a05:6e02:1041:c10:cee:9b3f:5668:3281])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm130071725e9.1.2026.12.22.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:53:44 -0800 (PST)
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-pm@vger.kernel.org,
        linux-doc@vger.kernel.org
Subject: [PATCH] interconnect: Expose core synchronization status in debugfs
Date: Tue, 22 Dec 2026 10:53:32 +0100
Message-ID: <20261222095332.44415-1-daniel.lezcano@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: wFsphWe0BAzdqWHZP3SpWwp7w7yVoSlH
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a48ab cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=KlQGjMvzxvt9ev6UGl8A:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfX612GzsrysKm3
 JriiVq7yNK17IuwttKENUP60R6WFgZ45ND0mZ9gJvSxjh9BtJJauvHD1oor9vYOLadr50Bu3rdE
 izKFVjYEWE+aLODHxQHHbM+dHSVmFI4=
X-Proofpoint-GUID: wFsphWe0BAzdqWHZP3SpWwp7w7yVoSlH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMyBTYWx0ZWRfXx6xsnrMYM/N0
 4GSbc5kYqGDp8p1jylJSreQoZjgDogpAJwA7ncXYhW8WHQthWzNJ2JXAlmnOC3RhvVUp9zvomZl
 QZNzqV2yvROvx7R2egM1U/T9o6wKfSRfpWd8Fypiyt/7Jy45DqpBPwTka/ELfupCt8Y2r2TXelJ
 yE8iScrPASXMbkXcYjY8XGAa9xdsF97i9wazKnWq3cV/TJaDo4P5Xi8Rp8oIOr3AkSVW/Q/ccDc
 0TN69TCkC6xopIKd6GER3SkwbjLE4NNaBxxUO75iSEKQ8tF3dItknXqf9F9GPHKtHOPtvEBrxr8
 9gbGUTvOaEXFenH6MxWFc6bWTGtEbY09HAYQhmwWDBBEiRVVuleIdoNBBHhN+nevNTzbCvXbLWO
 XCnVoVIb2IPD7nYojJqFG7Gs+l0lIEShoXvZNCUMtGqHXG79jr960gptU2kSSgldpVLNP5BGzHp
 WZx7NF7j7+Gvwoi7LUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220023

The interconnect core preserves the initial bandwidth of the nodes until
all the providers found in the device tree are synchronized. If an
expected provider never gets synchronized, for example because it or one
of its consumers has not probed, the initial bandwidth can remain in
place indefinitely, keeping interconnect clocks or other resources at
higher settings than the active consumers require and increasing power
consumption.

The existing debugfs summary shows bandwidth requests but does not
expose whether the core has released the initial bandwidth, nor which
providers are holding it. Add a read-only interconnect_status file
reporting whether the initial synchronization is done, followed by the
providers expected from the device tree. Each one is listed with its
first compatible string and its node, and two checkboxes telling whether
it is registered and whether its device got its sync_state() callback,
so the missing ones can be identified directly.

Factor out the criteria used to count the expected providers at
initialization in of_is_icc_provider(), so the list matches the count,
and match the registered providers against the nodes with
device_match_of_node(), as of_icc_get_from_provider() does.

Walk the list with icc_lock held, which protects the providers list and
synced_state. Read the state_synced flag of the device without its
device lock, as icc_sync_state() is called with the device lock held and
takes icc_lock.

Document the file and how an incomplete synchronization can affect
power.

The implementation, documentation and commit message were prepared with
OpenCode (gpt-6.1-sol) assistance, and reworked to list the expected
providers with OpenCode (claude-opus-5.5) assistance.

Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
---
 Documentation/driver-api/interconnect.rst | 29 ++++++++++++
 drivers/interconnect/core.c               | 58 ++++++++++++++++++++++-
 2 files changed, 85 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/interconnect.rst b/Documentation/driver-api/interconnect.rst
index cebb77b49d8d..bc91df5cb636 100644
--- a/Documentation/driver-api/interconnect.rst
+++ b/Documentation/driver-api/interconnect.rst
@@ -126,6 +126,35 @@ through dot to generate diagrams in many graphical formats::
         $ cat /sys/kernel/debug/interconnect/interconnect_graph | \
                 dot -Tsvg > interconnect_graph.svg
 
+``/sys/kernel/debug/interconnect/interconnect_status``:
+
+Show the synchronization state of the core and the providers expected from
+the device tree, excluding the core's ignore list, for example::
+
+        synced_state: 0
+        reg sync compatible                       node
+        [x] [x]  qcom,sm8550-cnoc-main            /soc@0/interconnect@1500000
+        [x] [ ]  qcom,sm8550-config-noc           /soc@0/interconnect@1600000
+        [ ] [ ]  qcom,sm8550-aggre1-noc           /soc@0/interconnect@16e0000
+        [x] [x]  qcom,sm8550-aggre2-noc           /soc@0/interconnect@1700000
+
+``synced_state`` is 1 once all the expected providers have been synchronized
+and the core has released the initial bandwidth of the nodes, or 0 otherwise.
+It is not reset when a provider is removed.
+
+Each expected provider is listed with its first compatible string and its
+device tree node. The ``reg`` column is checked if the provider is currently
+registered. The ``sync`` column is checked if the device of the registered
+provider got its ``sync_state()`` callback, as also reported by its
+``state_synced`` sysfs attribute.
+
+As long as ``synced_state`` is 0, the initial bandwidth of the nodes is kept as
+a floor, potentially keeping interconnect clocks or other resources at higher
+settings and increasing the power consumption. A provider which is not
+registered usually means its driver is not enabled or has not probed. A
+provider which is registered but not synced usually means one of its consumers
+has not probed, or its driver does not implement ``sync_state()``.
+
 The ``test-client`` directory provides interfaces for issuing BW requests to
 any arbitrary path. Note that for safety reasons, this feature is disabled by
 default without a Kconfig to enable it. Enabling it requires code changes to
diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..ed08bbf8c99c 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1232,14 +1232,19 @@ static const struct of_device_id __maybe_unused ignore_list[] = {
 	{}
 };
 
+static bool of_is_icc_provider(struct device_node *np)
+{
+	return of_property_present(np, "#interconnect-cells") &&
+	       likely(!of_match_node(ignore_list, np));
+}
+
 static int of_count_icc_providers(struct device_node *np)
 {
 	struct device_node *child;
 	int count = 0;
 
 	for_each_available_child_of_node(np, child) {
-		if (of_property_present(child, "#interconnect-cells") &&
-		    likely(!of_match_node(ignore_list, child)))
+		if (of_is_icc_provider(child))
 			count++;
 		count += of_count_icc_providers(child);
 	}
@@ -1247,6 +1252,53 @@ static int of_count_icc_providers(struct device_node *np)
 	return count;
 }
 
+static struct icc_provider *icc_provider_find(struct device_node *np)
+{
+	struct icc_provider *p;
+
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (device_match_of_node(p->dev, np))
+			return p;
+
+	return NULL;
+}
+
+static void icc_status_show_providers(struct seq_file *s,
+				      struct device_node *np)
+{
+	struct device_node *child;
+	struct icc_provider *p;
+
+	for_each_available_child_of_node(np, child) {
+		if (of_is_icc_provider(child)) {
+			p = icc_provider_find(child);
+			seq_printf(s, "[%c] [%c]  %-32pOFc %pOF\n",
+				   p ? 'x' : ' ',
+				   p && dev_state_synced(p->dev) ? 'x' : ' ',
+				   child, child);
+		}
+		icc_status_show_providers(s, child);
+	}
+}
+
+static int icc_status_show(struct seq_file *s, void *data)
+{
+	struct device_node *root;
+
+	root = of_find_node_by_path("/");
+
+	mutex_lock(&icc_lock);
+	seq_printf(s, "synced_state: %d\n", synced_state);
+	seq_printf(s, "reg sync %-32s node\n", "compatible");
+	icc_status_show_providers(s, root);
+	mutex_unlock(&icc_lock);
+
+	of_node_put(root);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(icc_status);
+
 void icc_sync_state(struct device *dev)
 {
 	struct icc_provider *p;
@@ -1296,6 +1348,8 @@ static int __init icc_init(void)
 			    icc_debugfs_dir, NULL, &icc_summary_fops);
 	debugfs_create_file("interconnect_graph", 0444,
 			    icc_debugfs_dir, NULL, &icc_graph_fops);
+	debugfs_create_file("interconnect_status", 0444,
+			    icc_debugfs_dir, NULL, &icc_status_fops);
 
 	icc_debugfs_client_init(icc_debugfs_dir);
 
-- 
2.53.0

