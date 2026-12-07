Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660251;
	b=QDYcjyM4ogOwBkQ1r5LszTYR15QgIJbXlT2gbZLcHmU5vlWRg0MdRJOi6L/UNEWZntSW
	 G750+RmvUCew/zY2lqHPtyMFwFqspo2vLohzfVEIODPauyy8wfO3AynJ4mEx6FaIHFhsz
	 qAdcKW1XNNlgfQmflMFfu+JFkePHt4uhrUOJ0T0FZtD+HHoLcDqytuI9rQjOlmi6Ca21H
	 DC+yNuGGfax/F2VnDHlezQU9L9eawI0aOxxfP+a2xArGpsVN8hap55MlCEntaUaRygyJg
	 VuK7+fGwei5wpolN/tf/kRiiIwuTBYvFZV1RhqyJ01yNJNeR+/tYe2GdM4jZ9eKs8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
	b=P3uxOHps1Q9+DXAMngBhoC7wzLjDFsRn7NzD+iYXjWdE51bUOCgtszkVJWtzr/9G512p
	 /XVYA+B7uLdmm91Jpluz38f/h9tJx8JQtv7h/fNHNoB+KVRfpEsxQF2rof6mAvnqXodMh
	 9xPKsMst3oj6vOydjcyDc1IphF7Y3Bt5vyxJ/DMKqKfNSQ+PMSisyYCHj4x8YmNVpTyC1
	 Y//hKfkl3V4hQMqZ0xrL/cBpHHJztWe22OhHhNYGuXP+lezRLyPNn7P8+XlADoxaqFFx+
	 rmOCXuC8dFfrwJ5SrQkGccuER1X/P3w45hvq1hD0h0ZbNHWUGNHLEcyOehspWLYsHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1OINMYK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A45606A322
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A45606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJFSHiGm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1OINMYK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVLeS3557484
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 16:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MosQpms5ZqedkDt5LNxaWP
	R3yc51sJzZfNPel1TPBd0=; b=oJFSHiGm6b04O0nuPeYZVWe4EikklIYEuk3bgi
	Sv3nGT1noEfGyPETq548AbjoDxaM+DMISDkcAIPzRRnKtSukpv6qxPqbfMbbof8d
	Yewk4p9vs2dfcGY+GBTnGLRGb2HezrxGe1QpVt8EVTdJG3lJ7BjUeNn3j59ng/nE
	p7NjgyLMQ0UxDVMtMcRYVKmS4k16KGI0TmFpWuItoJgIJh61MThhBlulIohblG/f
	nt/v91YZ9oUs1m/M48Pwo5AhgPFElWDdChib3O9bv/vnPLu4ueMA091HMFqQnK6n
	BcU1K3FWD87KYHUlA0DOCwgtOyvpgu8laSG1VyXiKxjjug6Q==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau9kwb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 16:17:29 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4fc2d32caso48907957b3.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660249; x=1797265049; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=Y1OINMYK1/ro1F2mX0ytdvPgbqWWw8bX0BDi+ZKh3+n0OZCTCoVkGqBUg6dsmW6bk3
         wNTG4mRqP9eWC1OesbkkLnMYb2F97q+Yrrj29CmVSyRGXSd07lEe8C9saC3y7UB+R2M6
         mIyC3vZ1pCWWFSuS+nTMxV4wGCLF5L8irh8xsJzRQgmdf94BYayVoVhsIpyG9MaUlm9/
         KiYBBlFvJyNS8DJicHdEiICehMGaaWkqtWoaH1HX8dc83WGzE0xk+7cwd2W1TDCVe/v0
         QNQ8eOwB7aShq6f68AFJNc0L3M2nMPbgy3DQNoVm/usPPLc00J9w5YhQ1PP7BXRf2IOT
         F54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660249; x=1797265049;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MosQpms5ZqedkDt5LNxaWPR3yc51sJzZfNPel1TPBd0=;
        b=StdWftSC7yy+JeJ2PNDnE/Y1+Fe8gJQoSelZaFMhzqByeYp8kv4HWY0k6vEsaeJbYK
         zaE6nUIv8SjTk3KF3VQ2wh8xtQlvqD/AjOymToJU6h0x0JTnhCI2CbrXX7CbsLe5eCfI
         VSTRBOvTyCkXS0JD4f5+daMqshJCeZqhPgm7lTccPmtHRqKAtL5XPhVACbUTNo5Hwyc7
         ce/Ewvy4ieY5kkfsd8BafCkB9X2d7FSKXMtlveUukXtBWuPlfnYwVpj2qHPmZ4W4yJKo
         hEPslMTHBltwdpA6TS6PPNV+V5DfzGBuDKyeDBFv5v71UJ9WnzG5OTQ21zPtwtZpvQbE
         D8RQ==
X-Forwarded-Encrypted: i=1; AL+hErEUecShJCoSjooUusapY25+Rcp8Ez4GBecNUCbSViK2Qjta2fs5X1zq5LFjnyziJmAV3+rGuKV5jQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEv9crmluiOMAULX5TVM4lQe7/BALo8N8BjrYLLI12D4as2MOeW
	KEZxAyjwbom/ApkGzDJLPLmYEXHN7i9G/dajwVTqzp8Rn1LPgfLDey37+OR7OuNtWzrAGN5HPb9
	YR3roBk3lNvPnQpdC8zcpFzCzhBh0WTDZZ0mnDMnxkbxq4QAAvass7Eaz+AxrbrmGUBnoaw==
X-Gm-Gg: AZFdTZdCoh9gfRRnKBaQt/wGRLARAt1NOfqzhpcVsDs6moUmhACT2wuXU0OWfIW6XUc
	4xCoLPEKQx/McWpX7SjPixOHuwWFe0mYsCeNa/qKAcPfe6VQmbeRh8YGWdnY1pAlkiMyca3UYOs
	iLyriYhaqso6QReA6JUbRIvaxV5tJxDcQ6g3x6G13YuzqBvY8GVBCPp9sIN5Bp0oIe6gGTLnANh
	kZtsqsceDPm9JSgbWETXJRMBm/xz9dN/uBpeO6Vjvp2rYqDvovpd5wFufGrvu5oj/PV9WDfU05f
	0Jiw/VtW6OMFQPhMedB+oCngCqCrIAF1NYk+Jr5pdP2OcTFibq6wuTP7CNvIOZj4pNbJWWVijiu
	mHyRYU55aAx6QtBc9iEkoobH50BEZeEJ55sX/fNakDvRqHHyS8GF6uVg=
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624447b3.52.1796660248586;
        Mon, 07 Dec 2026 08:17:28 -0800 (PST)
X-Received: by 2002:a05:690c:9b0b:b0:8b5:341:a109 with SMTP id 00721157ae682-8b660d5dc2fmr42624327b3.52.1796660247950;
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:27 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] remoteproc: qcom: pas: Handle the remote
 processors across hibernation
Date: Mon, 07 Dec 2026 18:17:13 +0200
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Oyw7CIBBFf6WZtSQwtihuTfwAt6YLBkbFpKUCN
 SaN/y4+lvfm3McCmVPgDLtmgcSPkEMcq1CrBtzVjhcWwVcNKFEriWtBrUg8xMJTik7cXRzEZLO
 4BuI02lLjomu1w7WXZFhBLZoSn8PzO3KC42EP/c/MM93YlU/9H0t8n+uF8mfJZhZ1YQhl16AhJ
 lQOlfV2g3KjDRJ6bc6u23rnVectaTbQv15vcv/tzdcAAAA=
X-Change-ID: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3145;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=DQzC2T7ZzjlcrZMRjI4oxPzc2TW+Ttl4v8p8Fmb/TUU=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwTpgETyY5/HB6aL4yrhGqELVq4UsP/V643u
 pyS3F3Pv5CJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcEwAKCRAbX0TJAJUV
 ViIOD/9xKVbP42eUn11Bzg5r7JpyQXFATmDGRwgPCTuiZk79nWvWOOF8e6GS9SgxFPSl2JaZD0M
 MDZKPnSKG1cEzFXz1XeE8C5ly9lJ+FIdTOutGBXwsR1YjvYCqNjmcah/2u+4Mn+VpdnaKKa1+lg
 chdpVlHjeF3dqKy6fFRpBGsDqV2EaAi8z5HEDBUk2hS0gyKphoNzKwRy9k6mAQmkLqaeUKGssky
 nwSK1aLPVurKAUTbw8Yivn6VuQPY8jQJxKMrWaRDFVKvBYUIDu81jmBY+c5SOgVd/aINp4ReHOd
 atHPOXuunRFvcq/truWdADIT7JTCBnQn49N2WfGoT34QgPxrogc7inIB/skM5+guhimqQyDu33M
 sU4ohxfNedk04gGVhTuYpH3aL8R32N4KFisX587f7QNo0pg5kQv4kqo+1GemkKjYt9EJ8fJJy5F
 3gJXSvdGL3DIAsexbz27T+ZtFOAe6K56TpGdar9SDo9lIFeiyTtBqxwKdWHlvZ1fixrWLJ7UOT7
 RNT3e7KPuHeFdX3Ni338hx80zHUCoodz4q9BzGKTEX4Ams713HrVUqWyeAh0ivDBF0EU8+4r1+6
 unev/pkNbc7tyeD9ywXm47efvZb+ulTgpwswOk9mqIzFMMC9BjSFSOvPs6Yj/d1+lPnjW7pet6o
 O8eVeOYTAbR9CLQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX6K6hZU2F44Qp
 +NezkOnUzq+V6BszTjAE3ElaC00DjkyhsuaaMi7GAVKHrwrT8wDfr8SL7bAhRvbhZX5+zkbknNW
 LSj6lckvA4JT/u5njzz1mugRuXtiNo8=
X-Proofpoint-ORIG-GUID: 2R7h9pWAZ47vWC2JMUg_gBioREjZx9ar
X-Proofpoint-GUID: 2R7h9pWAZ47vWC2JMUg_gBioREjZx9ar
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16dc19 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vNNW9D6zRpuwPAGVfsEA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfXyWpuij2vWG4k
 YKhJQr2cDxGzqcs4LbqHgleHLluLzkM5K9JbylSTYe6D/ofmgf/uboYtqp6FxvsHB2lId5PoaWI
 /noJjO8G7tkVfZsIb0W7hSNjBM+BU9kyv+2L6orzstfF7Zb53a+bpDsmiAGyvKu5hK9HMsLh5il
 doBhDOjrS84n/cbtwwbUKBZFoQYY1xJ9mgxoDc2n0JKuoiD0FcgD2jG1lRtlNNJFTkeycAQmZ4S
 3vSf6c81KJOdUZRWyduhfiJq6Wy5Fgwaj7bCSQ3m/CnetNOgCFWWrQmW3O53jveUf+/U88HTg7n
 IuW73GdHz/ja89L8OzotI/eegZJX/UPN3bgrDJOiw4NDMBHQqhhvtG5Skx9Nt3s9HX5I9nA1R7h
 wm3qtlIeDAVB85sP2tlSZCEwHU5hQaE1LlPUsz2EwsIOGwFydgQIOWRWx4RE047jiFKo3TnyZ+2
 +3HRf0febi7OEibeU3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070054

The remote processors do not survive a hibernation: the image is
restored after a power cycle, so the firmware is gone, and the kernel
that loaded the image may have booted some of them again. The restored
remoteproc driver believes they are still running, and everything on
top of them (GLINK, APR/GPR, the audio and the sensor stacks) is left
talking to a firmware that is not there.

Unbind the PAS devices before the image is created, which tears the
consumers down in order through the device links, and bind them again
after the restore, so that the remote processors the kernel starts are
booted from scratch, the ones the bootloader started are attached to
again, and the consumers are probed again. The first patch adds the
detach callback the unbind needs when the remote processor is to be
left running.

This is done from a PM notifier rather than from the PM callbacks of
the devices, as devices cannot be unbound and probed again from those:
probing is blocked for the whole transition.

Two limitations, both about the remote processors the kernel attaches
to and cannot restart, like the SoCCP on Glymur. Such a processor does
not reset its end of the GLINK transport on a detach, so attaching to
it again only works after a power cycle. That means a hibernation
which is given up on after the remote processors were unbound leaves
it unusable until the next boot, and the kernel that loads the image
must not have attached to it before it starts the restore. Nothing
enforces the latter yet. Ideas on how to deal with both are welcome.

One part of the second patch deserves attention: binding the remote
processors again probes their direct consumers again, but not the
devices that depend on those consumers through a link of their own and
were unbound before their supplier, like the SoundWire controller using
the clocks of a LPASS macro. The driver core does not probe those again
when the supplier comes back, so the patch gives every platform device
that lost its driver along the way another chance. That is a workaround
for a gap in the driver core, and I would rather fix it there if someone
can point me at the right place.

This depends on "soc: qcom: smp2p: Start over after a restore from
hibernation" from Birk Skyum:
https://lore.kernel.org/r/179158127177.70185.5691100900886332545@pm.me

Bjorn has applied it as commit df7a6d730249 on the drivers-for-7.5
branch of
git://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git, but it is
not in linux-next yet as of next-20261204, which this series is based
on.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (2):
      remoteproc: qcom: pas: Add a detach callback
      remoteproc: qcom: pas: Unbind the remote processors across hibernation

 drivers/remoteproc/qcom_q6v5_pas.c | 286 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 284 insertions(+), 2 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261023-b4-remoteproc-qcom-pas-hibernation-546c23d0b9e1

Best regards,
-- 

Abel

