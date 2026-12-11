Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989596;
	b=mWwsQxNr6qF1puYRga9SYpgkyyK6fL+Jk6CfnJmb89/rpbdUUwAc3p4k9hMd6vzROhD2
	 yQK/lQtzn732BxkWaMXxD4h4HAuZGTipnpxrKq6rn5CsbZNxFt6iGAv3B/kIQNf3CTWMG
	 /LHnxIVCX6RGJt36Nsl0b7Vxrbv+oWFqNkYh4datnIaSmb19nSYeBvEI4YY/OU6ezHqYk
	 aceRG41a95z6anxt52/ErPdRYtpOESMO9bbmQOtYhEafPqWdslZysGSxmKL8rYXxbslLG
	 dH8kOoCBi6a+V2d7q4dNV79cEcjrcRaNGuyV2g2+tsU/HRQi/sO7NQbyFnzyXBC3i0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=;
	b=JR/PAcyCB5Bcr7IBP0OA7s5A8EmaSgN0V9TfQhl6AQXGcsmNLhDaCQxRVjOnFbAdapkk
	 rlG189/FdiSHF7EbrrberV3LX7oIXW/X67umpEJQHiM78WjeqZe1kABYexHKd0eNfT6Wv
	 SJJpz7HoE1VVqLev9EMsiSVi0/tHKlkE2uY1l1t5LPWWhSNrdD5iOProWpaPQN09qb795
	 ppa0mEFmeLQTvGhS4PZ3QQoGgdX4mitO14PyWafGgDAkYls2QFk9H9uvAYgGiXxjgOoK6
	 cquRntqk17HS2XoQ2PS6FE0FYvkb+QwFUh5OOu0nQNP0K+c9tWHoQ/sz6raSlxEPXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2rM+Gka;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mLOVVt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CA2606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2rM+Gka;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mLOVVt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8prg6904784
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:46:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=; b=A2rM+GkaI+kQnqOV
	PgXsJ9Gdw+NRbRZUwzJrHrkKtKRhghOoKrMDObs6CwCSjMQ6p0gnLdJGkMDqFRuD
	M8fGP8dBbenD3tIXIy5MWvMCqkcEBwBSotZkL9AzxwHrTrGXocE1O0dY4mGXMfR2
	MnAjHlACv0yGHRoops1/2jHdp1dPtxykStGT5RT3EMIDlkmINdn1pPcQZVm5JuSx
	hszIDk325O1fYar7BsDUOooXOZ0umEgSu2hxMCkMyV8N2tlDBjJy76PKEGEvsDb0
	xsJPIV65tBOikhLA55UTTGJvZGLhQdXit5O8rF7ibk2kmbf/wJidyMmuS4gI2gr7
	6SQ1fw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa907-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:46:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso1726741cf.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 03:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989594; x=1797594394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=;
        b=g7mLOVVt3aHHspNewBMxf4Bv/wdD5msUKsGFCYHC9CCQdbD2ILI5vqYXVIVWemfsxm
         lm64NBv5AREXuQObIb+o15I70ftX/K55hBBKMXtx+bs2S0TfHFke2hKUjx+qOgxl3m2Q
         sA/4FnIKzG5F+PI2uqrZrP5ASgY+NY02qTV6G5JE//BRDDGu8MwBY3rRFBs4HvO2D/AW
         3Gr11oijn6eLhu2CCHr8PGb9w3v7o2KzPjBtkQVAvqNAE0Hpe33vUdsH8Y/QIIBM/MuZ
         xLBwA81DLQ1RlopCbtTovofO8r5ET0bQA3SHPv/WyWE/6ybhcLntviqEa64QwvM50Gsx
         XudQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989594; x=1797594394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0aK6SP7OE/iibJrQeDd0JuHl4S4MDr8pkNVx8FVVygs=;
        b=bGqc1urTHXcJyO1ctOm3AF/sJksTKwId0J0211BLgfc0l3qO1WiOM0Epu5qTNcI9MM
         Oojd9uuEgHgfOQVRLxKq+z8t1lrro4QAf1zyPm1M1SAdEK0eaGyvFWGGw+CQW+5o7H8j
         Xai6tTYQk/np+FQ9PciYWjBYEBXQB96Lo5+BrYxB4o4M04abg8L1Y10EPJ6ko9VHF3VG
         01Q554JYA+EM3YkuIZS5JM5GB6k49ennMfGN52moDFKw/xTjJaco3I3rPdrXxi3RzqA9
         /KZHGSPI+GUtndE9XifogGcRmlCVMv1eQR+ykwXTxDNPZHjlAfRqJKDROnHEhF+0XCsg
         qVXg==
X-Forwarded-Encrypted: i=1; AL+hErHNH6ow9OzpiOJ6Xg/eBdXK/AXgZI2/O40EhCKCaIWMyq/liUJ3OPBhCSovucmRVZTPRn4PO0bbtQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9hnIamZ7Rc3x9ZIqTrfLlrQUzEKeaTVFBNxtOd8o+kloQYiIUh
	rzjq3FmmWCEGIMFB+5238WTxjE4DTLb7Ea5III363kItNhp8LF8HkzAmHJ2Kkz6kwYManXyLmUa
	JpIf/Dr/M3l2JQe7gbG9xLeWcNYokqe6d6MxvVSi0L7icxF7kwO530QtX+0ApbhA7CEZNiQ==
X-Gm-Gg: AZFdTZfxJLlCmHm5Q3vfYL10rrzCT/C74DLmbUXSjCI4RyY8kaCKw6fCfSOBqHcjAhJ
	GOCDwYRq3ncv7lD96Hw3zvCAsq3LyJRf57T+YTnTKnHgNewH6wA973iYORBIJzEg08LfUV0/mCV
	cypOm1Ol1mwQnZONLV+75ozhhNouy+O5+pnMPpeEQQw5PNIUpZVwHExKKZc1pAAO0nCCbv3Q1kb
	kczLE88Yn5Vc00X6bc2AfCoEYoY7p3B8QnMkUAqaEYGZRYokHCvrHyHac0N7YTeWMhjX/8AbLwJ
	5JwpH1vDfL0B4L1woC/SbSgLz+cB+M9XuSoQkY0VtDwFWcT1AqdOMLvjSuUtoe36qREqPoPSg2n
	Mjm38BctOl+t6B6WN2e87hftYf7+nH2o2fPs3Q50OJJzrCS1N1a5T090IvHSrSs2cjvdgE1M=
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr45008041cf.1.1796989593667;
        Fri, 11 Dec 2026 03:46:33 -0800 (PST)
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr45007801cf.1.1796989593253;
        Fri, 11 Dec 2026 03:46:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950064sm74412866b.27.2026.12.11.03.46.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:46:32 -0800 (PST)
Message-ID: <70b74dd7-5d12-492f-b741-007082a1e83a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:46:31 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] interconnect: qcom: sm8550: enable QoS configuration
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Georgi Djakov <djakov@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261210-topic-sm8550-upstream-icc-qos-v1-1-36eb72498dc6@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8550-upstream-icc-qos-v1-1-36eb72498dc6@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX4hnTXaaCdzak
 VxM8T1OlLmUjk2HkW5GYO1vg+qlJ+MznUimrK9Vy8QV1kKzCl7OtxcoFRSjzUDtzRl3XZpc0pQV
 pACIlZdOEhLZD8Geuu5+mv32iO9JVb0=
X-Proofpoint-GUID: coG5itnHdQD8mbkevA1LQ9z6498ZRtXW
X-Proofpoint-ORIG-GUID: coG5itnHdQD8mbkevA1LQ9z6498ZRtXW
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1be29a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=KKsbK0jdUwZpUdX-QKwA:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfXycCNLzSL6odq
 H1iuv6EAlfY+/qp/2vRJB5/jPsJ9AB4U15k+kue0gAnsQXGhqtIyVvS/OduEfrE3vYgQ/nNdElt
 28yb7TKTTO62gMzgKbJ8Q9F5wyB9t3q+A69ClMYiP7Yyvz+j2KeebGTl64AwkNsdzLbS0iO55dv
 7y0jfxv0hJhwABoqmJGkr2kLuL9V7rUspdTU3vHRo8B2SSrYumfqL2hpRGnD3J2KxKglNSNOqKq
 YG15NkeqSDenSbMcQSzM7jH7lT+ufrFb6JaLFjox830dAHvmg3DHE3X0ihZspcIIlMA2LeX6YYX
 SEHmzzzCnaHlFtkHslcu1R9Ah01gE9/yQKfKmNiBqyTYKl9vvMU8TsMW0/b2eZ3Z17Rf/iIsQTp
 FCmG670nJWE5dufJqZWZZ3ezwbFI1fMiV6Kwbwun5kH6SZUp5lwxcHI9hKreaDbEBTgLjmJJTJl
 mXGomVJO2hmIqOGxBMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110046

On 12/10/26 6:05 PM, Neil Armstrong wrote:
> Enable QoS configuration for master ports based on the
> downstream interconnect driver.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
