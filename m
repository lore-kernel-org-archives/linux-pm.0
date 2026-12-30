Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673975;
	b=fXfYZ3XNzlsMy3kP2POl8Fqe95WdIcR1/frCBC2f+pYrYfQS6UF0GsNGv/YJ9ZRxvSDe
	 XusPRqPQU1Y54aUx8s5duyHXzPOy8YScsTb+4ElrK1H0WB8Lx7gl5p/yiIPX17GC6X7jW
	 BQ0wZYnLZxS0O40ykOiWamf1MfPNLhjyLxYjbem0/ccWFt/UOrH6cBiu2OQfCn0gI+tAQ
	 DnV1+T0nAouhzXxbSLBicSzF5+4qfGfjwfHJEhTTNz56S8daBBfHrax5VAaweqpI/EnhK
	 biv7qXsD8f0x3WFEGBvI8p4JRMwyvSCiuwJvCgd6fWbOupDrpzB/mHd0xTewmo9PzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=;
	b=T0v64JEd7+eQXGZnXMKkXhtNt+NFMJs4mqU8xvDW8Cc8spFEX1vqzXBN8DvrYqcqrPg5
	 VziyFMoJgCMb2//nURcmJdGJxpnOVjTuDxP4UcZ4xIvoNpuLyQ+4BMPv7brCWqMycT+NQ
	 qAN+Q6w2gdX4KtQsDyIdY2koSeUI78gp6yq/aZ282FYXsKbdqJ+cIB2MoCpTlm+llqpJf
	 Zcgm7t5Dh7+zGS0ahef7PPE14e4kanWqXV3UF74uKnDwt6rgmQBLCqQVhYQUAbIqnJMNM
	 0bO58Na+KZv9wb45nMuUX9cseftOpX759wrhW/9zSyWE7VgtGFSTXc6pFI+BDTQbdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l88R/nVe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbuFGfzU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F689606A683
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 23:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F689606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l88R/nVe;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbuFGfzU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUKp7od3190412
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 23:39:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=; b=l88R/nVem1elTrG5
	pqC435SRBawSaDUjPuslS3u/j+02Ng8J+Jwqayyp1a39a0jSgLZ/LMaoSkVQjWuA
	q7KeA9gd5J00btOzUeEIS5o47VXprC4hOxcU0jlhUL/afy/YExxqjlXjPwP6DzEn
	3kNtiOKNXgJ383X6UKfryGzyQ3/Lbsy0FimNfDr3nVTYFuhv1sO1+A0eCKyY6rZs
	DmcgBbvxM5nLuFH9QIoRGQf960b9ugu4tcpMvK7FJ65owPtbO5DacsO5NEuvRruH
	ec/Si3iQE12T+IjcHTr1nIq9guvwnQdQf4gWqbAye6FHcNdW0dkphKzwOwuOKrSS
	osH/5A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx89fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 23:39:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b0b5cdadfso1502498585a.1
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 15:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798673973; x=1799278773; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=;
        b=MbuFGfzUw+GtxUgA0N0EglyUW6oqaK8INmwFxVBhgBFQhI1pFxCf8L3ai3jLkdQEja
         yJVKDgkc39BY+ECj7BzMtNh2slEgb2KLkbghIg0G2NakUbML+uPZP7sCvJTevZtG+n5M
         5Ja0Jr1jtgm8JgCaW64JiKrxiRVgg5JaNcbRSZrt24Qp1cNUG3gwr+42HlOcuj6SqUxk
         7PzOr4oQGN70pXIRuc4gSkYHIReX9xLoFrhO8I3BIA8YlllOBQ+FlndJfV93IylcfSuX
         UX4gDpuXVWKYQuQdPPoNJpTf0SqBQ0ugNUI4MgdvcRYEqm7syxR763puT/8owLJrlmPq
         KkHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673973; x=1799278773;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=;
        b=fxpkgpIzPfsoMfJsta+CAV5x6+EfNQTvK58szHEcOr+iits4DpnSOY2Pz5gL2dVqkQ
         RTKXA/Hs4MsbhUiMY6POcex4SlK2q2NtlSdMdlyiHAhLkwWVPiDZLa5vd+o8oGlWuHcd
         k1P+CwrwuOTIvIo4BncHG7YclRGwK4UfKbI4h68meryQLxksIXFyr40TFSS3oZpqjqpM
         iLYP8lH0HTt/UUzF4M+Cvu12zrTCZEyucvBiALk21zf9+ZBijiY5prgt0A4H4eCQdIVU
         3OSc97wWcbtQ/jNGgnoaDPaPWg1KE+KWBdgb5kXIZo62j3tXumglZlVXyq85sHEEig0k
         K07w==
X-Forwarded-Encrypted: i=1; AL+hErGyjsRzn+lQZ1o4LWjk4TN5eOOOWKYwo/nI5q6gfm16JBZi2+1leNxNd5j3HsLq8utqOy/ZiIdpPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmxkut7TOlhh6lsLjvL23TxMLQtiFN9QCStCKoMGdKJse8Zoqy
	/51AIcJQf/SAWQkU/kBbzMOOd0YZkYxG+PoKvTFPf2RPo6U30ArOdxOhr01jRY5wXZojAZbOzEd
	diu52WzRjNRR4edEX5cen0Ujc6nyL9Dt09RvhCuWz6Hwn5lsV95FZ8NwjPpBuIA==
X-Gm-Gg: AZFdTZeU7U/S63NLKulX04TdhYRSde757N+gIq8PAT1C0psYogyd4Z2+YAKGHY8ccgC
	k0hdMwDM+7lZQJNkTwOJUyyyHic5Jx64qHIlwRzvMNgKi0DNjR0X7iEnl8mMuUaklWHV5oKV15o
	9c9TLr2H3ZekGbVlGRlq3nYgpExuZWO+nn0fUnOKLDt6nOLccZb0+XFXCpprvu6PJvxD6v80rJY
	obUWppl1c0nCjTsyLG/K06R7URufvUx5yG7dh/N96WvqzJthbOIgtV8TO8MM8T+A/AEIlqs6xeS
	7V0zbHnOQKHBNrlWDn2EGKrd5waaNUA+oDQEuU2F44SqLNyVXJmIjM7hFuWGXyPaYyggZtNn9Nd
	OI9itFNZm89EvpwD676JIa2YA1zzGUCpm3Qt++tblYVlfhRiwHGflHMY/R3ugI1NCb2AgGMclQx
	U7Z2oB5llUSGOXXRdhzMlS5wFl7m0jtc+qUv6DkNNp8pavEMKlk+0udRNJRJOYzQyKByJcKdjoN
	tR2JHo=
X-Received: by 2002:a05:620a:2b8f:b0:953:c0d2:eb75 with SMTP id af79cd13be357-955a2ef33ffmr4800161285a.39.1798673973199;
        Wed, 30 Dec 2026 15:39:33 -0800 (PST)
X-Received: by 2002:a05:620a:2b8f:b0:953:c0d2:eb75 with SMTP id af79cd13be357-955a2ef33ffmr4800158585a.39.1798673972732;
        Wed, 30 Dec 2026 15:39:32 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm810544375e9.1.2026.12.30.15.39.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:39:31 -0800 (PST)
Date: Thu, 31 Dec 2026 00:39:30 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
Message-ID: <azWWMvTF3E5U45bW@tern>
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Proofpoint-GUID: n8OFs5s-hTILrqYvE_Tivg5y1KDT-H77
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA5MiBTYWx0ZWRfXxEwXZJjTEyMS
 2kKY8ThD8KtDQ+p+eCiMIgN1ezuRaES9dVmn4sBcal6A1AgXciJ5c0uuxQKyDEbdhbH6z/gqhgW
 J7BY/bPePT5S3ITgjHsmXlBHxPnnhuwzMKmGcYxCpPIs4Sw5Hv6Vbd+BZUBRoYbqI55tdRF52G/
 7kbMLddRz6IAN4+k/8o8R3RCRcPrp5WXHGx2P+QEWatWbXk6TcScOjLd0G+p4xghUsWvNg5c9sw
 jikolDpAAGPpyPhh6wfcXLeVN03vZf8/bG4t5o7a+8CI96AbW4m+oRDCscShf75joz3CIO/USx9
 Aqx01sZAh1ND0xFMn7kOqr0lXY2/yD0K3OkAch5SKrVYWO/bITdT6b4IMbhVm4G/yJjyYg6H1tO
 zEN++H/cfOoEyjSFbp6lRFjKj1lrLPggVqtaNcMrBgdwuSF/hgcRQ1qR4+2+he1ba3SwANeHAdT
 lt1JKi5my1Wk87/8rrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA5MiBTYWx0ZWRfX2pCwXQot6ZQY
 cHxrAjGNaitpCSn74oQWikGMH24dmavWAh3BKq+hbY1HsDA/H/mKWy1BnCqPXA5mmZS8EjSi1EN
 IhgkTW1M5p6oG5OYkwsrwxjm1hOCZ6k=
X-Proofpoint-ORIG-GUID: n8OFs5s-hTILrqYvE_Tivg5y1KDT-H77
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b359635 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9MhusB8KXfMa8ba9QJkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300092

Hi,

On Sat, Dec 05, 2026 at 11:39:58PM +0800, Xilin Wu wrote:
> When the SoC leaves its deepest system low power state (CX collapse and
> AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
> QoS and safety registers of the aggregate NoC, including those of the
> PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
> every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
> (PCI0) and its configuration path (CN1), so these writes hit an
> unclocked NoC: a fatal NoC error, the secure watchdog expires and the
> board is reset by PS_HOLD during s2idle.

On a ThinkPad X13s, 7.4-rc6 rebooted on resume from s2idle. With this
patch, it resumed fine 3 times out of 3.

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # sc8280xp-lenovo-thinkpad-x13s

-- 
Loïc Minier
